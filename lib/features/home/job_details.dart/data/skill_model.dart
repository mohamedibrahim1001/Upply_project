class SkillModel {
  final int? skillId; 
  final String skillName;

  SkillModel({
    this.skillId,
    required this.skillName,
  });

  factory SkillModel.fromJson(Map<String, dynamic> json) {
    return SkillModel(
      skillId: json['skillId'],
      skillName: json['skillName'],
    );
  }
}