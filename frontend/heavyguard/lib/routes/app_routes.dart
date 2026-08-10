// import 'package:flutter/material.dart';

// import '../screens/auth/login_screen.dart';
// import '../screens/auth/register_screen.dart';
// import '../screens/home/home_screen.dart';
// import '../screens/splash/splash_screen.dart';
// import '../screens/upload/upload_screen.dart';
// import '../screens/processing/processing_screen.dart';
// import '../screens/result/parameter_screen.dart';
// import '../screens/result/result_screen.dart';
// import '../screens/report/report_screen.dart';
// import '../screens/profile/profile_screen.dart';
// class AppRoutes {
//   static const String splash = "/";
//   static const String login = "/login";
//   static const String register = "/register";
//   static const String home = "/home";
//   static const upload="/upload";
// static const processing="/processing";
// static const parameters="/parameters";
// static const result="/result";
// static const reports="/reports";
// static const profile="/profile";
//   static Map<String, WidgetBuilder> routes = {
//     splash: (context) => const SplashScreen(),
//     login: (context) => const LoginScreen(),
//     register: (context) => const RegisterScreen(),
//     home: (context) => const HomeScreen(),
//     upload:(context)=>const UploadScreen(),
// processing:(context)=>const ProcessingScreen(),
// parameters:(context)=>const ParameterScreen(),
// result:(context)=>const ResultScreen(),
// reports:(context)=>const ReportsScreen(),
// profile:(context)=>const ProfileScreen(),
//   };
// }

import 'package:flutter/material.dart';

import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/report/report_screen.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/upload/upload_screen.dart';

class AppRoutes {
  static const String splash = "/";
  static const String login = "/login";
  static const String register = "/register";
  static const String home = "/home";
  static const String upload = "/upload";
  static const String reports = "/reports";
  static const String profile = "/profile";

  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    login: (context) => const LoginScreen(),
    register: (context) => const RegisterScreen(),
    home: (context) => const HomeScreen(),
    upload: (context) => const UploadScreen(),
    reports: (context) => const ReportsScreen(),
    profile: (context) => const ProfileScreen(),
  };
}