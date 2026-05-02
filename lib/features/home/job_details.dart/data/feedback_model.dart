class FeedbackModel {
  final String summary;
  final int jobMatchScore;
  final Map<String, dynamic> score;
  final Map<String, dynamic> feedback;
  final Map<String, dynamic> fixes;
  final List<dynamic> topStrengths;
  final List<dynamic> quickWins;
  final List<dynamic> matchedSkills;
  final List<dynamic> missingSkills;

  FeedbackModel({
    required this.summary,
    required this.jobMatchScore,
    required this.score,
    required this.feedback,
    required this.fixes,
    required this.topStrengths,
    required this.quickWins,
    required this.matchedSkills,
    required this.missingSkills,
  });

  factory FeedbackModel.fromJson(Map<String, dynamic> json) {
    return FeedbackModel(
      summary: json['summary'] ?? '',
      jobMatchScore: json['jobMatchScore'] ?? 0,
      score: json['score'] ?? {},
      feedback: json['feedback'] ?? {},
      fixes: json['fixes'] ?? {},
      topStrengths: json['topStrengths'] ?? [],
      quickWins: json['quickWins'] ?? [],
      matchedSkills: json['matchedSkills'] ?? [],
      missingSkills: json['missingSkills'] ?? [],
    );
  }
}