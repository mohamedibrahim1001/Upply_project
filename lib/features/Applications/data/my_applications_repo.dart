import 'package:upply_app/core/network/api_service.dart';

class MyApplicationsRepo {
  final ApiService _apiService = ApiService();

  Future<List> getMyApplications() async {
    try {
      final response = await _apiService.get('/applications/me');

      return response['content']; 
    } catch (e) {
      print("ERROR Applications: $e");
      return [];
    }
  }
}