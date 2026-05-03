class ProjectsModel {
  final int id;
  final String projectTitle;
  final String projectURL;
  final String technologies;
  final String startDate;
  final String endDate;
  final String description;

  ProjectsModel(
    this.id,
    this.projectTitle,
    this.projectURL,
    this.technologies,
    this.startDate,
    this.endDate,
    this.description,
  );

  factory ProjectsModel.fromJson(Map<String, dynamic> json) {
    return ProjectsModel(
      json['id'] ?? 0,
      json['title'] ?? '',
      json['projectUrl'] ?? '',
      json['technologies'] ?? '',
      json['startDate'] ?? '',
      json['endDate'] ?? '',
      json['description'] ?? '',
    );
  }
}