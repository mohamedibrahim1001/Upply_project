
import 'package:upply_app/core/network/api_service.dart';
import 'package:upply_app/features/home/data/job_model.dart';

class JobsRepo {
  ApiService _apiService = ApiService();

  //get job
  Future<List<JobModel>> getAllJobs() async {
    List<JobModel> allJobs = [];

    int page = 0;
    int totalPages = 1;

    while (page < totalPages) {
      final response = await _apiService.get('/jobs?page=$page&size=10');

      final List content = response['content'];

      final jobs = content.map((job) {
        print("jobSource: ${job['jobSource']}");
        return JobModel.fromJson(job);
      }).toList();

      allJobs.addAll(jobs);

      totalPages = response['totalPages'];
      page++;
    }

    return allJobs;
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
