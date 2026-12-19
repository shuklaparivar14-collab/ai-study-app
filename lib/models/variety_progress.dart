
import 'question_attempt.dart';
import 'question_variety.dart';

class VarietyProgress {
  final String varietyId;
  final List<QuestionAttempt> attempts;

  final DateTime? lastReviewedAt;
  final DateTime? nextReviewAt;

  final VarietyMastery mastery;

  const VarietyProgress({
    required this.varietyId,
    this.attempts = const [],
    this.lastReviewedAt,
    this.nextReviewAt,
    this.mastery = VarietyMastery.notStarted,
  });

  int get totalAttempts => attempts.length;

  int get evaluatedAttempts {
    return attempts.where((attempt) {
      return attempt.outcome != AttemptOutcome.pendingEvaluation;
    }).length;
  }

  int get correctAttempts {
    return attempts.where((attempt) {
      return attempt.outcome == AttemptOutcome.correct;
    }).length;
  }

  int get partiallyCorrectAttempts {
    return attempts.where((attempt) {
      return attempt.outcome == AttemptOutcome.partiallyCorrect;
    }).length;
  }

  int get incorrectAttempts {
    return attempts.where((attempt) {
      return attempt.outcome == AttemptOutcome.incorrect;
    }).length;
  }

  double get exactAccuracy {
    if (evaluatedAttempts == 0) {
      return 0.0;
    }

    return correctAttempts / evaluatedAttempts;
  }

  bool get hasPendingEvaluation {
    return attempts.any((attempt) {
      return attempt.outcome == AttemptOutcome.pendingEvaluation;
    });
  }

  bool get isReviewDue {
    final reviewDate = nextReviewAt;

    if (reviewDate == null) {
      return false;
    }

    return !DateTime.now().isBefore(reviewDate);
  }
}
