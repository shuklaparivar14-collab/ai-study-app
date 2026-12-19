
enum VarietyMastery {
  undiscovered,
  notStarted,
  learning,
  developing,
  mastered,
  needsRevision,
}

class QuestionVariety {
  final String id;
  final String subject;
  final String grade;
  final String board;
  final String chapter;
  final String topic;
  final String subtopic;

  final String varietyName;
  final String description;

  final int questionsAttempted;
  final int correctAnswers;
  final int consecutiveCorrect;
  final int availableSourceQuestions;

  final VarietyMastery mastery;

  final List<String> commonMistakes;
  final List<String> requiredSkills;

  const QuestionVariety({
    required this.id,
    required this.subject,
    required this.grade,
    required this.board,
    required this.chapter,
    required this.topic,
    required this.subtopic,
    required this.varietyName,
    required this.description,
    this.questionsAttempted = 0,
    this.correctAnswers = 0,
    this.consecutiveCorrect = 0,
    this.availableSourceQuestions = 0,
    this.mastery = VarietyMastery.notStarted,
    this.commonMistakes = const [],
    this.requiredSkills = const [],
  });

  double get accuracy {
    if (questionsAttempted == 0) return 0;
    return correctAnswers / questionsAttempted;
  }
}
