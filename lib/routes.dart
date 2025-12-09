import 'package:flutter/material.dart';
import 'package:quotation_maker/feature/auth/domain/entities/user_entity.dart';
import 'package:quotation_maker/feature/auth/presentation/screens/email_verify_screen.dart';
import 'package:quotation_maker/feature/auth/presentation/screens/forgot_password_screen.dart';
import 'package:quotation_maker/feature/auth/presentation/screens/login_screen.dart';
import 'package:quotation_maker/feature/auth/presentation/screens/register_screen.dart';

class AppRouter {
  static const login = "/login";
  static const register = "/register";
  static const forgotPassword = "/forgot-password";
  static const emailVerification = "/email-verification";

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (context) => LoginScreen());
      case register:
        return MaterialPageRoute(builder: (context) => RegisterScreen());
      case forgotPassword:
        return MaterialPageRoute(builder: (context) => ForgotPasswordScreen());
      case emailVerification:
        final user = settings.arguments as UserEntity;
        return MaterialPageRoute(
          builder: (context) => EmailVerifyScreen(user: user),
        );
      default:
        return MaterialPageRoute(
          builder: (context) => Center(child: Text("404 Not Defined")),
        );
    }
  }
}
