import 'package:flutter/material.dart';

class ApiError {
  final String message;
  final int? statuscode;

  ApiError({required this.message, this.statuscode});

  @override
  String toString() {
    return '$message';
  }
}