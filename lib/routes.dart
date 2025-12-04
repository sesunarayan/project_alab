import 'package:flutter/material.dart';
import 'package:project_sample/screens/post_screen.dart';
import 'package:project_sample/screens/profilescreen.dart';
import 'package:project_sample/screens/settings_screen.dart';
import 'screens/login_screen.dart';
import 'screens/otp_screen.dart';
import 'screens/dashboard_screen.dart';

Map<String, WidgetBuilder> appRoutes = {
  '/login': (_) => const LoginScreen(),
  '/otp': (_) => const OtpScreen(),
  '/dashboard': (_) => const DashboardScreen(),
  '/posts': (_) => const PostsScreen(),
  '/profile': (_) => const ProfileScreen(),
  '/setting': (_) => const SettingsScreen(),
};