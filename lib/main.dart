import 'package:flutter/material.dart';
import 'package:neta/login.dart';
import 'package:neta/themes/app_theme.dart';

void main() {
  runApp(MaterialApp(
    home: LoginPage(),
    theme: AppTheme.light,
    darkTheme: AppTheme.dark,
    themeMode: ThemeMode.system,
    debugShowCheckedModeBanner: false,
  ));
}

//   runApp(const MaterialApp(home: SignUpPage(), debugShowCheckedModeBanner: false));
