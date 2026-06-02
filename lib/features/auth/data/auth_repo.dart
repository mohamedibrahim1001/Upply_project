
import 'package:upply_app/core/network/api_erroe.dart';

import 'package:upply_app/core/network/api_service.dart';
import 'package:upply_app/core/utils/pref_helper.dart';
import 'package:upply_app/features/auth/data/Login_response.dart';


class AuthRepo {
  ApiService apiService = ApiService();

  //login
  Future<LoginResponse> login(String email, String password) async {
  try {
    final response = await apiService.post('/auth/login', {
      'email': email,
      'password': password,
    });

    final loginResponse = LoginResponse.fromJson(response);

    await PrefHelper.saveToken(loginResponse.token);

    return loginResponse;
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
