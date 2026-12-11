import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gridpass/l10n/app_localizations.dart';
import 'package:gridpass/core/theme/app_theme.dart';
import 'package:gridpass/core/widgets/loading_error_view.dart';
import '../bloc/quiz_bloc.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocBuilder<QuizBloc, QuizState>(
      builder: (context, state) {
        return LoadingErrorView(
          isLoading: state.isLoading,
          error: state.error,
          onRetry: () => context.read<QuizBloc>().add(const QuizQuestionsRequested()),
          builder: (context) {
            final question = state.currentQuestion;
            if (question == null) {
              return Center(
                child: Text(l10n.quizNoQuestions,
                    style: const TextStyle(color: AppTheme.textMuted)),
              );
            }

            final totalQuestions = state.questions.length;
            final progress = state.questionNumber / totalQuestions;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(fontSize: 32,
                              fontWeight: FontWeight.w900,
                              height: 1.1,
                              color: Colors.white
                          ),
                          children: [
                            TextSpan(text: '${l10n.quizTitleLine1}\n'),
                            TextSpan(text: l10n.quizTitleHighlight,
                                style: const TextStyle(
                                    fontStyle: FontStyle.italic,
                                    color: AppTheme.primaryRed
                                )
                            )
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppTheme.surface,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppTheme.borderSubtle)
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.bolt, size: 16, color: AppTheme.warningAmber),
                                Text('${state.streak}', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                              ],
                            ),
                            Text(l10n.quizStreak, style: const TextStyle(fontSize: 9, color: AppTheme.textMuted))
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.questionProgress(state.questionNumber, totalQuestions),
                        style: const TextStyle(fontSize: 11, color: AppTheme
                            .textMuted, fontWeight: FontWeight.w700)
                      ),
                      Text('${(progress * 100).round()}%', style: const TextStyle(
                          fontSize: 11, fontWeight: FontWeight.w800)
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 6,
                      backgroundColor: AppTheme.surface,
                      color: AppTheme.primaryRed
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppTheme.borderSubtle)
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(question.category,
                            style: const TextStyle(
                                fontSize: 11,
                                color: AppTheme.textMuted,
                                fontWeight: FontWeight.w800
                            )
                        ),
                        const SizedBox(height: 10),
                        Text(question.question, style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            height: 1.35)),
                        const SizedBox(height: 16),
                        ...List.generate(question.options.length, (index) {
                          final answered = state.selectedAnswer != null;
                          final isCorrect = index == question.correctIndex;
                          final isWrong = answered && state.selectedAnswer == index && !isCorrect;

                          Color borderColor = AppTheme.borderSubtle;
                          if (answered && isCorrect) borderColor = AppTheme.successGreen;
                          if (isWrong) borderColor = AppTheme.primaryRed;

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: InkWell(
                              onTap: answered ? null : () => context.read<QuizBloc>().add(AnswerSubmitted(index)),
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: AppTheme.surfaceElevated,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: borderColor, width: (answered && (isCorrect || isWrong)) ? 1.5 : 1)
                                ),
                                child: Row(
                                  children: [
                                    Text(String.fromCharCode(65 + index),
                                        style: const TextStyle(
                                            color: AppTheme.textMuted,
                                            fontWeight: FontWeight.w800
                                        )
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(child: Text(question.options[index],
                                        style: const TextStyle(fontWeight: FontWeight.w600))
                                    ),
                                    if (answered && isCorrect) const Icon(Icons.check, color: AppTheme.successGreen, size: 18)
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                  if (state.selectedAnswer != null) ...[
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceElevated,
                        borderRadius: BorderRadius.circular(12)
                      ),
                      child: Text(question.explanation, style: const TextStyle(fontSize: 13, color: AppTheme.textMuted))
                    ),
                  ],
                  const SizedBox(height: 18),
                  ElevatedButton(
                    onPressed: state.selectedAnswer == null ? null : () => context.read<QuizBloc>().add(const NextQuestionRequested()),
                    child: Text(l10n.nextQuestion)
                  ),
                ],
              ),
            );
          }
        );
      },
    );
  }
}