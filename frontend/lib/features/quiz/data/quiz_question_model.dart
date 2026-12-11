import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'quiz_question_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class QuizQuestionModel extends Equatable {
  final int id;
  final String category;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const QuizQuestionModel({
    required this.id,
    required this.category,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  factory QuizQuestionModel.fromJson(Map<String, dynamic> json) => _$QuizQuestionModelFromJson(json);

  @override
  List<Object?> get props => [
    id,
    category,
    question,
    options,
    correctIndex,
    explanation,
  ];
}