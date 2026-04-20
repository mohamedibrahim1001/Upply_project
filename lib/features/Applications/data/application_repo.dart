import 'package:upply_app/core/network/api_service.dart';

class ApplicationRepo {
  final ApiService apiService = ApiService();

  Future<void> applyToJob({
    required int jobId,
    required int resumeId,
  }) async {
    await apiService.post(
      '/applications',
      {
        "jobId": jobId,
        "resumeId": resumeId,
        "coverLetter": ""
      },
    );
  }
}