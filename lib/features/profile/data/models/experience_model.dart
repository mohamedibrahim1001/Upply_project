class ExperienceModel {
  final int id;
  final String jobTitle;
  final String organization;
  final String startDate;
  final String endDate;
  final String description;

  ExperienceModel(
    this.id,
    this.jobTitle,
    this.organization,
    this.startDate,
    this.endDate,
    this.description,
  );

  factory ExperienceModel.fromJson(Map<String, dynamic> json) {
    return ExperienceModel(
      json['id'] as int? ?? 0,
      json['title'] as String? ?? '',
      json['organization'] as String? ?? '',
      json['startDate'] as String? ?? '',
      json['endDate'] as String? ?? '',
      json['description'] as String? ?? '',
    );
  }
}
