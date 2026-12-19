
enum AttemptOutcome {
  correct,
  partiallyCorrect,
  incorrect,
  pendingEvaluation,
}

enum AssistanceLevel {
  independent,
  hintUsed,
  guided,
  fullyAssisted,
}

class QuestionAttempt {
  final String id;
  final String questionId;
  final String varietyId;

  final String submittedAnswer;
  final String? workingText;
  final String? feedback;
  final String? errorCategory;

  final AttemptOutcome outcome;
  final AssistanceLevel assistanceLevel;

  final Duration timeSpent;
  final DateTime attemptedAt;

  const QuestionAttempt({
    required this.id,
    required this.questionId,
    required this.varietyId,
    required this.submittedAnswer,
    this.workingText,
    this.feedback,
    this.errorCategory,
    required this.outcome,
    required this.assistanceLevel,
    required this.timeSpent,
    required this.attemptedAt,
  });
}
