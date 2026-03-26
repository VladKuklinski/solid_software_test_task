// ignore_for_file: use_build_context_synchronously, public_member_api_docs

import 'package:flutter/material.dart';
import 'package:test_task/app/core/constants/app_constants.dart';
import 'package:test_task/app/core/services/storage_service.dart';
import 'package:test_task/app/presentation/screens/home_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final StorageService _storageService = StorageService();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Color?>(
      future: _storageService.getColor(),
      builder: (context, snapshot) {
        final hasSavedColor = snapshot.data != null;

        return Scaffold(
          body: Center(
            child: hasSavedColor
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ElevatedButton(
                        onPressed: () => _continueWithSavedColor(context),
                        child: const Text(AppConstants.continueButtonText),
                      ),
                      ElevatedButton(
                        onPressed: () => _restartApp(context),
                        child: const Text(AppConstants.restartButtonText),
                      ),
                    ],
                  )
                : ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HomeScreen(),
                        ),
                      );
                    },
                    child: const Text(AppConstants.tapToStart),
                  ),
          ),
        );
      },
    );
  }

  Future<void> _continueWithSavedColor(BuildContext context) async {
    final savedColor =
        await _storageService.getColor() ?? AppConstants.defaultColor;

    if (!mounted) return;

    await Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => HomeScreen(initialColor: savedColor),
      ),
    );
  }

  Future<void> _restartApp(BuildContext context) async {
    await _storageService.clearColor();

    if (!mounted) return;

    await Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const HomeScreen(),
      ),
    );
  }
}
