import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:upply_app/core/network/api_exceptions.dart';
import 'package:upply_app/core/network/dio_client.dart';

class ApiService {
  final DioClient _dioClient =
      DioClient(); //عشان اقدر استخدم ال DioClient ف الكلاس ده

  //CRUD METHODS

  //get
  Future<dynamic> get(String endPoint) async {
    try {
      final response = await _dioClient.dio.get(endPoint);
      return response.data;
    } on DioError catch (e) {
      //return ApiExceptions.handleError(e);
      throw ApiExceptions.handleError(e);
    }
  }
  //get file 
  Future<dynamic> getFile(String endPoint) async {
  try {
    final response = await _dioClient.dio.get(
      endPoint,
      options: Options(
        responseType: ResponseType.bytes,
      ),
    );
    return response.data;
  } on DioError catch (e) {
    throw ApiExceptions.handleError(e);
  }
}

  //post
  Future<dynamic> post(String endPoint, dynamic body) async {
  try {
    final response = await _dioClient.dio.post(
      endPoint,
      data: body,
    );
    return response.data;
  } on DioError catch (e) {
    throw ApiExceptions.handleError(e);
  }
}

  //put,update
  Future<dynamic> put(String endPoint,Map<String,dynamic>body) async {
    try {
      final response = await _dioClient.dio.put(endPoint,data: body);
      return response.data;
    } on DioError catch (e) {
     // return ApiExceptions.handleError(e);
     throw ApiExceptions.handleError(e);
    }
  }

  //delete
  // Future<dynamic> delete(String endPoint,Map<String,dynamic>body) async {
  //   try {
  //     final response = await _dioClient.dio.delete(endPoint,data: body);
  //     return response.data;
  //   } on DioError catch (e) {
  //     //return ApiExceptions.handleError(e);
  //     throw ApiExceptions.handleError(e);
  //   }
  // }

//   Future<dynamic> delete(String endPoint, {Map<String, dynamic>? body}) async {
//   try {
//     final response = await _dioClient.dio.delete(
//       endPoint,
//       data: body,
//     );
//     return response.data;
//   } on DioError catch (e) {
//     throw ApiExceptions.handleError(e);
//   }
// }

Future<dynamic> delete(String endPoint) async {
  try {
    final response = await _dioClient.dio.delete(endPoint);
    return response.data;
  } on DioError catch (e) {
    throw ApiExceptions.handleError(e);
  }
}
}
