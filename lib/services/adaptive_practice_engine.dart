
import '../models/question_variety.dart';

class AdaptivePracticeEngine {
  /// Select varieties according to their current learning needs.
  List<QuestionVariety> selectNextVarieties(
    List<QuestionVariety> varieties,
  ) {
    final pending = varieties
        .where(
          (v) => v.mastery != VarietyMastery.mastered,
        )
        .toList();

    pending.sort((a, b) {
      return _priority(a.mastery)
          .compareTo(_priority(b.mastery));
    });

    return pending;
  }

  int _priority(VarietyMastery mastery) {
    switch (mastery) {
      case VarietyMastery.needsRevision:
        return 0;
      case VarietyMastery.learning:
        return 1;
      case VarietyMastery.developing:
        return 2;
      case VarietyMastery.notStarted:
        return 3;
      case VarietyMastery.undiscovered:
        return 4;
      case VarietyMastery.mastered:
        return 5;
    }
  }

  /// Calculates a provisional mastery score.
  double calculateMasteryScore({
    required double accuracy,
    required double independence,
    required double reasoning,
    required double transfer,
    required double retention,
  }) {
    return (
      accuracy * 0.20 +
      independence * 0.20 +
      reasoning * 0.20 +
      transfer * 0.20 +
      retention * 0.20
    ).clamp(0.0, 1.0);
  }

  /// Determines the next learning action.
  String recommendNextAction({
    required double accuracy,
    required double independence,
    required double reasoning,
    required double transfer,
    required bool delayedReviewDue,
  }) {
    if (accuracy < 0.60) {
      return 'RETEACH_CONCEPT';
    }

    if (independence < 0.60) {
      return 'GUIDED_TO_INDEPENDENT_PRACTICE';
    }

    if (reasoning < 0.60) {
      return 'REASONING_PRACTICE';
    }

    if (transfer < 0.60) {
      return 'NEW_VARIATION_PRACTICE';
    }

    if (delayedReviewDue) {
      return 'DELAYED_RETRIEVAL_TEST';
    }

    return 'CONTINUE_TO_NEXT_VARIETY';
  }

  /// Calculates a provisional next review interval.
  Duration nextReviewInterval(double masteryScore) {
    if (masteryScore < 0.50) {
      return const Duration(hours: 1);
    }

    if (masteryScore < 0.70) {
      return const Duration(days: 1);
    }

    if (masteryScore < 0.85) {
      return const Duration(days: 3);
    }

    if (masteryScore < 0.95) {
      return const Duration(days: 7);
    }

    return const Duration(days: 14);
  }
}
