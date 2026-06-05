import 'package:flutter/material.dart';
import 'package:app_links/app_links.dart';
import 'package:upply_app/features/auth/view/forgot_password.dart/reset_password_view.dart';

class DeepLinkHandler {
  static final AppLinks _appLinks = AppLinks();

  static Future<void> init(BuildContext context) async {
    try {
      
      final uri = await _appLinks.getInitialAppLink();

      if (uri != null) {
        _handleLink(context, uri);
      }

      
      _appLinks.uriLinkStream.listen((uri) {
        if (uri != null) {
          _handleLink(context, uri);
        }
      });

    } catch (e) {
      print("Deep link error: $e");
    }
  }

  static void _handleLink(BuildContext context, Uri uri) {
    if (uri.path == '/reset-password') {
      final token = uri.queryParameters['token'];

      print("TOKEN: $token");

      if (token != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => ResetPasswordView(token: token),
          ),
        );
      }
    }
  }
}