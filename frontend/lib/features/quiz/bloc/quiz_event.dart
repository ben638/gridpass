part of 'quiz_bloc.dart';

sealed class QuizEvent extends Equatable {
  const QuizEvent();

  @override
  List<Object?> get props => [];
}

final class QuizQuestionsRequested extends QuizEvent {
  const QuizQuestionsRequested();
}

final class AnswerSubmitted extends QuizEvent {
  final int selectedIndex;

  const AnswerSubmitted(this.selectedIndex);

  @override
  List<Object?> get props => [selectedIndex];
}

final class NextQuestionRequested extends QuizEvent {
  const NextQuestionRequested();
}