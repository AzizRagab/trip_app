import 'package:flutter/material.dart';
import '../screens/login_screen.dart';
import '../screens/home_screen.dart';
import '../screens/dummy_screen.dart';

class AppRoutes {
  static const String login = '/';
  static const String home = '/home';
  static const String dummy = '/dummy';

  static Map<String, WidgetBuilder> routes = {
    login: (context) => const LoginScreen(),
    home: (context) => const HomeScreen(),
    dummy: (context) => const DummyScreen(),
  };
}
