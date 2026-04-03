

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
      json['id'],
      json['title'], // ⚠️ مهم جدًا
      json['organization'],
      json['startDate'],
      json['endDate'],
      json['description'],
    );
  }
}