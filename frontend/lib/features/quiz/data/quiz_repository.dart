import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:gridpass/features/quiz/data/quiz_question_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:gridpass/core/api/dio_client.dart';

class QuizRepository {
  static const _answersKey = 'quiz_answers';
  static const _currentIndexKey = 'quiz_current_index';
  static const _streakKey = 'quiz_streak';

  final DioClient _client;

  QuizRepository(this._client);

  Future<List<QuizQuestionModel>> getQuestions({required String lang}) async {
    try {
      final response = await _client.dio.get('/quiz/questions', queryParameters: {'lang': lang});
      final list = response.data as List<dynamic>;
      return list
          .map((json) => QuizQuestionModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw Exception('Erreur réseau (${e.response?.statusCode ?? 'offline'})');
    }
  }

  Future<({Map<String, int> answers, int currentIndex, int streak})> loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final rawAnswers = prefs.getString(_answersKey);
    final decoded = rawAnswers == null ? <String, int>{} : (jsonDecode(rawAnswers) as Map<String, dynamic>).map((key, value) => MapEntry(key, value as int));

    return (
      answers: decoded,
      currentIndex: prefs.getInt(_currentIndexKey) ?? 0,
      streak: prefs.getInt(_streakKey) ?? 0,
    );
  }

  Future<void> saveProgress({required Map<String, int> answers, required int currentIndex, required int streak}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_answersKey, jsonEncode(answers));
    await prefs.setInt(_currentIndexKey, currentIndex);
    await prefs.setInt(_streakKey, streak);
  }

  Future<void> clearProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_answersKey);
    await prefs.remove(_currentIndexKey);
    await prefs.remove(_streakKey);
  }
}