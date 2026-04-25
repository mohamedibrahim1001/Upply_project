import 'package:upply_app/features/home/job_details.dart/data/skill_model.dart';

class JobDetailsModel {
  final int id;
  final String title;
  final String organizationName;
  final String type;
  final String seniority;
  final String model;
  final String status;
  final String location;
  final String description;
  final String createdDate;
  final String? jobSource;
  final List<SkillModel> skills;

  JobDetailsModel({
    required this.id,
    required this.title,
    required this.organizationName,
    required this.type,
    required this.seniority,
    required this.model,
    required this.status,
    required this.location,
    required this.description,
    required this.createdDate,
     this.jobSource,
    required this.skills,
  });

  factory JobDetailsModel.fromJson(Map<String, dynamic> json) {
    return JobDetailsModel(
      id: json['id'],
      title: json['title'] ?? '',
      organizationName: json['organizationName'] ?? '',
      type: json['type'] ?? '',
      seniority: json['seniority'] ?? '',
      model: json['model'] ?? '',
      status: json['status'] ?? '',
      location: json['location'] ?? '',
      description: json['description'] ?? '',
      createdDate: json['createdDate'] ?? '',
      jobSource: json['jobSource'] ?? '',
      skills: (json['skills'] as List)
          .map((e) => SkillModel.fromJson(e))
          .toList(),
    );
  }
}
