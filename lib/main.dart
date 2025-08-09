import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'register_screen.dart';
import 'diary_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // 0 = login, 1 = register, 2 = diary
  int _screenIndex = 0;

  void _goToRegister() {
    setState(() {
      _screenIndex = 1;
    });
  }

  void _goToLogin() {
    setState(() {
      _screenIndex = 0;
    });
  }

  void _onLoginSuccess() {
    setState(() {
      _screenIndex = 2;
    });
  }

  void _onRegisterSuccess() {
    setState(() {
      _screenIndex = 2;
    });
  }

  void _onLogout() {
    setState(() {
      _screenIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screen;
    switch (_screenIndex) {
      case 0:
        screen = LoginScreen(
          onRegister: _goToRegister,
          onLoginSuccess: _onLoginSuccess,
        );
        break;
      case 1:
        screen = RegisterScreen(
          onLogin: _goToLogin,
          onRegisterSuccess: _onRegisterSuccess,
        );
        break;
      case 2:
        screen = DiaryScreen(onLogout: _onLogout);
        break;
      default:
        screen = LoginScreen(
          onRegister: _goToRegister,
          onLoginSuccess: _onLoginSuccess,
        );
    }
    return MaterialApp(
      title: 'Yosef Diary',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: screen,
    );
  }
}
