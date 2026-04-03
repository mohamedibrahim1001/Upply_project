import 'package:dio/dio.dart';
import 'package:upply_app/core/network/api_erroe.dart';
import 'package:upply_app/core/network/api_exceptions.dart';
import 'package:upply_app/core/network/api_service.dart';
import 'package:upply_app/core/utils/pref_helper.dart';
import 'package:upply_app/features/auth/data/Login_response.dart';
import 'package:upply_app/features/auth/data/user_model.dart';

class AuthRepo {
  ApiService apiService = ApiService();

  //login
  Future<UserModel> login(String email, String password) async {
    try {
      final response = await apiService.post('/auth/login', {
        'email': email,
        'password': password,
      });

      final loginResponse = LoginResponse.fromJson(response);

      await PrefHelper.saveToken(loginResponse.token);

      final userResponse = await apiService.get('/user/me');

      return UserModel.fromJson(userResponse);
    } catch (e) {
      if (e is ApiError) {
        throw e;
      }
      throw ApiError(message: "Unexpected error occurred");
    }
  }

  //Register
  Future<void> register(
  String firstName,
  String lastName,
  String email,
  String password,
) async {
  try {
    await apiService.post('/auth/register', {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'password': password,
    });

  } catch (e) {
    if (e is ApiError) {
      throw e;
    }
    throw ApiError(message: "Register failed");
  }
}
}
