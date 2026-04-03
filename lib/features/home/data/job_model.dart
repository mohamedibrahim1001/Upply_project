class JobModel {
  final int id;
  final String title;
  final String organizationName;
  final String type;
  final String location;
  final String model;
  final String createdDate;

  JobModel({
    required this.id,
    required this.title,
    required this.organizationName,
    required this.type,
    required this.location,
    required this.model,
    required this.createdDate,
  });

  factory JobModel.fromJson(Map<String, dynamic> json) {
    return JobModel(
      id: json['id'],
      title: json['title'] ?? '',
      organizationName: json['organizationName'] ?? '',
      type: json['type'] ?? '',
      location: json['location'] ?? '',
      model: json['model'] ?? '',
      createdDate: json['createdDate'] ?? '',
    );
  }
}