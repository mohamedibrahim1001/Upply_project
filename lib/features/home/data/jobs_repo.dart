import 'package:dio/dio.dart';
import 'package:upply_app/core/network/api_service.dart';
import 'package:upply_app/features/home/data/job_model.dart';

class JobsRepo {
  ApiService _apiService = ApiService();

  //get job
  Future<List<JobModel>> getJobs() async {
    try {
      final response = await _apiService.get('/jobs?page=0&size=10');
      return (response['content'] as List)
          .map((job) => JobModel.fromJson(job))
          .toList();
          
    } catch (e) {
      print(e.toString());
      return [];
    }
  }

  Future<List<JobModel>> searchJobs(String keyword) async {
  try {
    final response = await _apiService.get(
      '/jobs/search?pageNumber=0&size=10&keyword=$keyword',
    );

    final List data = response['content'];

    return data.map((job) => JobModel.fromJson(job)).toList();
  } catch (e) {
    print(e.toString());
    return [];
  }
}
}
