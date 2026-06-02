import 'package:dio/dio.dart';
import 'package:upply_app/core/network/api_service.dart';
import 'package:upply_app/features/profile/data/models/Projects_model.dart';
import 'package:upply_app/features/profile/data/models/experience_model.dart';
import 'package:upply_app/features/profile/data/models/link_model.dart';
import 'package:upply_app/features/profile/data/models/skills_model.dart';

class ProfileRepo {

  ApiService apiService = ApiService();


  //Personal Information
  Future<void> updateProfile({
    required String firstName,
    required String lastName,
    String? university,
  }) async {

    await apiService.put(
      '/user/me',
      {
        "firstName": firstName,
        "lastName": lastName,
        "university": university,
      },
    );
  }

  

Future<void> deleteSkill(int id) async {
  await apiService.delete('/user/me/skills/$id');
}

  //Communication Links
  

  Future<void> addLinks(List<LinkModel> links) async {
  for (final link in links) {
    await apiService.post(
      '/user/me/social-links',
      link.toJson(),
    );
  }
}


// UPDATE LINK
Future<void> updateLink(int id, LinkModel link) async {
  await apiService.put(
  '/user/me/social-links/$id',
  link.toJson(),
);
}


// DELETE LINK
Future<void> deleteLink(int id) async {
  await apiService.delete('/user/me/social-links/$id');
}



//Skills

Future<void> addSkills(List<SkillModel> skills) async {

  for (final skill in skills) {

    await apiService.post(
      '/user/me/skills',
      {
        "skillName": skill.skillName,
      },
    );

  }

}

//Experiences
Future<void> addExperiences(List<ExperienceModel> experiences) async {

  for (final exp in experiences) {

    await apiService.post(
      '/user/me/experiences',
      {
        "title": exp.jobTitle,
        "organization": exp.organization,
        "startDate": exp.startDate, 
        "endDate": exp.endDate,
        "description": exp.description,
      },
    );

  }

}

//UPDATE EXP
Future<void> updateExperience(int id, ExperienceModel exp) async {
  await apiService.put(
    '/user/me/experiences/$id',
    {
      "title": exp.jobTitle,
      "organization": exp.organization,
      "startDate": exp.startDate,
      "endDate": exp.endDate,
      "description": exp.description,
    },
  );
}

// DELETE EXP
Future<void> deleteExperience(int id) async {
  await apiService.delete(
    '/user/me/experiences/$id',
  );
}



//projects
Future<void> addProjects(List<ProjectsModel> projects) async {
  for (final project in projects) {
    await apiService.post(
      '/user/me/projects',
      {
        "title": project.projectTitle,
        "projectUrl": project.projectURL,
        "startDate": project.startDate,
        "endDate": project.endDate,
        "technologies": project.technologies,
        "description": project.description,
      },
    );
  }
}

//UPDATE PROJ
Future<void> updateProject(int id, ProjectsModel project) async {
  await apiService.put(
    '/user/me/projects/$id',
    {
      "title": project.projectTitle,
      "projectUrl": project.projectURL,
      "startDate": project.startDate,
      "endDate": project.endDate,
      "technologies": project.technologies,
      "description": project.description,
    },
  );
}

// DELETE PROJ
Future<void> deleteProject(int id) async {
  await apiService.delete('/user/me/projects/$id');
}

//Upload Resume
Future<Map<String, dynamic>> uploadResume(String filePath) async {
  FormData formData = FormData.fromMap({
    "file": await MultipartFile.fromFile(filePath),
  });

  final response = await apiService.post(
    '/user/me/resume',
    formData,
  );

  return response;
}

//Last Resume
Future<Map<String, dynamic>?> getLastResume() async {
  try {
    final response = await apiService.get('/user/me/resume/last');
    return response;
  } catch (e) {
    return null;
  }
}

//Delete Resume
Future<void> deleteResume(int id) async {
  await apiService.delete('/user/me/resume/$id');
}
//Download Resume
Future<List<int>> downloadResume(int id) async {
  final data = await apiService.getFile(
    '/user/me/resume/download/$id',
  );

  return data;
}

Future<List<dynamic>> getAllResumes() async {
  final response = await apiService.get('/user/me/resume');
  return response;
}

Future<Map<String, dynamic>> previewParsedResume(int resumeId) async {
  final res = await apiService.get(
    '/user/me/resume/parse/$resumeId/preview',
  );

  return res;
}

Future<void> confirmAutoFill(int resumeId, List<String> skills) async {
  await apiService.post(
    '/user/me/resume/parse/$resumeId/confirm',
    {
      "applyPersonal": false,
      "applyExperiences": true,
      "applyProjects": true,
      "applySocialLinks": false,
      "selectedSkills": skills,  
    },
  );
}

}