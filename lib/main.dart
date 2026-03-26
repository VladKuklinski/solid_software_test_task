// ignore_for_file: public_member_api_docs

import 'package:flutter/material.dart';
import 'package:test_task/app/core/constants/app_constants.dart';
import 'package:test_task/app/presentation/screens/welcome_screen.dart';

void main() {
  runApp(const MyApp());
}

// ignore: prefer_match_file_name
class MyApp extends StatelessWidget {
  const MyApp({super.key});

   @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appTitle,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const WelcomeScreen(),
    );
  }
}
