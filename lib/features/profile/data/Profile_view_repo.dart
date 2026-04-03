import 'package:upply_app/core/network/api_service.dart';
import 'package:upply_app/features/auth/data/user_model.dart';

import 'package:upply_app/features/profile/data/models/Projects_model.dart';
import 'package:upply_app/features/profile/data/models/experience_model.dart';
import 'package:upply_app/features/profile/data/models/link_model.dart';
import 'package:upply_app/features/profile/data/models/skills_model.dart';

class ProfileViewRepo {
  ApiService apiService = ApiService();

  Future<UserModel> getUser() async {
    final response = await apiService.get('/user/me');
    return UserModel.fromJson(response);
  }

  //Skills
  Future<List<SkillModel>> getSkills() async {
    final response = await apiService.get('/user/me');

    final List data = response['skills'];

    return data
        .map((e) => SkillModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  //ExperienceModel
  //get
  Future<List<ExperienceModel>> getExperiences() async {
    final response = await apiService.get('/user/me');

    final List data = response['experiences'];

    return data
        .map((e) => ExperienceModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
  //put
  

  //ProjectsModel
  Future<List<ProjectsModel>> getProjects() async {
    final response = await apiService.get('/user/me');

    final List data = response['projects'];

    return data
        .map((e) => ProjectsModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  //links
  Future<List<LinkModel>> getLinks() async {
  final response = await apiService.get('/user/me');

  final List data = response['socialLinks'];

  return data
      .map((e) => LinkModel.fromJson(e as Map<String, dynamic>))
      .toList();
}
}
