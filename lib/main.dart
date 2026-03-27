// ignore_for_file: public_member_api_docs, avoid_non_null_assertion

import 'package:flutter/material.dart';
import 'package:test_task/app/presentation/screens/welcome_screen.dart';
import 'package:test_task/l10n/app_localizations.dart';

void main() {
  runApp(const MyApp());
}

// ignore: prefer_match_file_name
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const WelcomeScreen(),
    );
  }
}
