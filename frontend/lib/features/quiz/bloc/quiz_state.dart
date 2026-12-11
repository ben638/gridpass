part of 'quiz_bloc.dart';

class QuizState extends Equatable {
  final List<QuizQuestionModel> questions;
  final int currentIndex;
  final Map<String, int> savedAnswers;
  final int streak;
  final bool isLoading;
  final String? error;

  const QuizState({
    this.questions = const [],
    this.currentIndex = 0,
    this.savedAnswers = const {},
    this.streak = 0,
    this.isLoading = false,
    this.error,
  });

  QuizQuestionModel? get currentQuestion {
    if (questions.isEmpty) return null;
    return questions[currentIndex.clamp(0, questions.length - 1)];
  }

  int? get selectedAnswer {
    final question = currentQuestion;
    if (question == null) return null;
    return savedAnswers[question.id.toString()];
  }

  int get questionNumber => currentIndex + 1;

  QuizState copyWith({
    List<QuizQuestionModel>? questions,
    int? currentIndex,
    Map<String, int>? savedAnswers,
    int? streak,
    bool? isJustAnsweredCorrectly,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return QuizState(
      questions: questions ?? this.questions,
      currentIndex: currentIndex ?? this.currentIndex,
      savedAnswers: savedAnswers ?? this.savedAnswers,
      streak: streak ?? this.streak,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [
    questions,
    currentIndex,
    savedAnswers,
    streak,
    isLoading,
    error,
  ];
}
