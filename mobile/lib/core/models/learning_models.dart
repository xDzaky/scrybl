enum MasteryStatus { mastered, reviewNeeded, active, locked }

class MasteryNode {
  const MasteryNode({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.status,
    required this.isVideoLesson,
  });

  final String id;
  final String title;
  final String subtitle;
  final MasteryStatus status;
  final bool isVideoLesson;
}

class MistakeItem {
  const MistakeItem({
    required this.id,
    required this.subject,
    required this.chapter,
    required this.questionPreview,
    required this.userAnswer,
    required this.reviewLabel,
    required this.isDueToday,
    required this.aruExplanation,
  });

  final String id;
  final String subject;
  final String chapter;
  final String questionPreview;
  final String userAnswer;
  final String reviewLabel;
  final bool isDueToday;
  final String aruExplanation;
}

class ExamQuestion {
  const ExamQuestion({
    required this.number,
    required this.topic,
    required this.question,
    required this.options,
    required this.correctIndex,
  });

  final int number;
  final String topic;
  final String question;
  final List<String> options;
  final int correctIndex;
}
