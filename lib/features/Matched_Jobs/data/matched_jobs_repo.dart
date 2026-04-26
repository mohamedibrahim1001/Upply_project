import 'package:upply_app/core/network/api_service.dart';

class MatchedJobsRepo {
  final ApiService _apiService = ApiService();

  Future<List<dynamic>> getMatchedJobs() async {
    try {
      final response = await _apiService.get('/jobs/matched');

      
      return response;
    } catch (e) {
      print('Error fetching matched jobs: $e');
      return [];
    }
  }

  Future<Map<String, dynamic>> getJobDetails(int id) async {
  final response = await ApiService().get('/jobs/$id');
  return response;
}


}