import 'package:dio/dio.dart';
import 'package:upply_app/core/network/dio_client.dart';

class NotificationRepo {
  final Dio dio = DioClient().dio;

  Future<void> sendDeviceToken(String token) async {
    try {
      final response = await dio.post(
        '/user/me/device-token/$token',
      );

      print("✅ Device token sent");
    } catch (e) {
      print("❌ Error sending token");
      print(e);
    }
  }
}