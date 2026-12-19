
enum QuestionSource {
  textbook,
  allen,
  previousYearPaper,
  schoolPaper,
  uploadedPdf,
  aiGenerated,
}

enum QuestionDifficulty {
  foundation,
  standard,
  challenging,
  olympiad,
}

enum QuestionStatus {
  notAttempted,
  learning,
  mastered,
}

class Question {
  final String id;
  final String subject;
  final String grade;
  final String board;
  final String chapter;
  final String topic;
  final String subtopic;
  final String varietyId;
  final String questionText;
  final String? answer;
  final String? explanation;
  final QuestionSource source;
  final QuestionDifficulty difficulty;
  final QuestionStatus status;
  final String? sourceReference;
  final List<String> keywords;
  final DateTime createdAt;

  const Question({
    required this.id,
    required this.subject,
    required this.grade,
    required this.board,
    required this.chapter,
    required this.topic,
    required this.subtopic,
    required this.varietyId,
    required this.questionText,
    this.answer,
    this.explanation,
    required this.source,
    required this.difficulty,
    this.status = QuestionStatus.notAttempted,
    this.sourceReference,
    this.keywords = const [],
    required this.createdAt,
  });
}
