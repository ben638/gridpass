import 'dart:ui';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gridpass/features/quiz/data/quiz_question_model.dart';

import '../data/quiz_repository.dart';

part 'quiz_event.dart';
part 'quiz_state.dart';

class QuizBloc extends Bloc<QuizEvent, QuizState> {
  final QuizRepository _repository;

  QuizBloc({required this._repository}) : super(const QuizState(isLoading: true)) {
    on<QuizQuestionsRequested>(_onQuestionsRequested);
    on<AnswerSubmitted>(_onAnswerSubmitted);
    on<NextQuestionRequested>(_onNextQuestionRequested);
  }

  Future<void> _onQuestionsRequested(QuizQuestionsRequested event, Emitter<QuizState> emit) async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final questions = await _repository.getQuestions(lang: PlatformDispatcher.instance.locale.languageCode);
      final progress = await _repository.loadProgress();
      final safeIndex = questions.isEmpty ? 0 : progress.currentIndex.clamp(0, questions.length - 1);
      emit(state.copyWith(
        questions: questions,
        currentIndex: safeIndex,
        savedAnswers: progress.answers,
        streak: progress.streak,
        isJustAnsweredCorrectly: false,
        isLoading: false,
      ));
    } catch (_) {
      emit(state.copyWith(
        isLoading: false,
        error: 'Impossible de charger les questions.',
      ));
    }
  }

  Future<void> _onAnswerSubmitted(AnswerSubmitted event, Emitter<QuizState> emit) async {
    final question = state.currentQuestion;
    if (question == null || state.selectedAnswer != null) return;

    final isCorrect = event.selectedIndex == question.correctIndex;
    final updatedStreak = isCorrect ? state.streak + 1 : 0;
    final updatedAnswers = Map<String, int>.from(state.savedAnswers)
      ..[question.id.toString()] = event.selectedIndex;

    await _repository.saveProgress(
      answers: updatedAnswers,
      currentIndex: state.currentIndex,
      streak: updatedStreak,
    );

    emit(state.copyWith(
      savedAnswers: updatedAnswers,
      streak: updatedStreak,
      isJustAnsweredCorrectly: isCorrect,
    ));
  }

  Future<void> _onNextQuestionRequested(NextQuestionRequested event, Emitter<QuizState> emit) async {
    if (state.selectedAnswer == null || state.questions.isEmpty) return;

    final nextIndex = (state.currentIndex + 1) % state.questions.length;

    await _repository.saveProgress(
      answers: state.savedAnswers,
      currentIndex: nextIndex,
      streak: state.streak,
    );

    emit(state.copyWith(
      currentIndex: nextIndex,
      isJustAnsweredCorrectly: false,
    ));
  }
}