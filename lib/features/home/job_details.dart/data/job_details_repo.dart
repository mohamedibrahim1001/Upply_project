import 'package:upply_app/core/network/api_service.dart';
import 'package:upply_app/features/home/job_details.dart/data/Job_Details_Model.dart';

class JobDetailsRepo {
  ApiService apiService = ApiService();

  Future<JobDetailsModel?> getJobDetails(int id) async {
    try {
      final response = await apiService.get('/jobs/$id');

      return JobDetailsModel.fromJson(response);
    } catch (e) {
      print(e.toString());
      return null;
    }
  }
}