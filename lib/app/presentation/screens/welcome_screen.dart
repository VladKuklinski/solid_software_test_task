// ignore: lines_longer_than_80_chars
// ignore_for_file: use_build_context_synchronously, public_member_api_docs, avoid_non_null_assertion

import 'package:flutter/material.dart';
import 'package:test_task/app/core/constants/app_constants.dart';
import 'package:test_task/app/core/services/storage_service.dart';
import 'package:test_task/app/presentation/screens/home_screen.dart';
import 'package:test_task/l10n/app_localizations.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final StorageService _storageService = StorageService();

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return FutureBuilder<Color?>(
      future: _storageService.getColor(),
      builder: (_, snapshot) {
        final body = (snapshot.data == null)
            ? StartButton(onPressed: _start, text: loc.tapToStartText)
            : SavedColorActions(
                continueCallback: _continueWithSavedColor,
                restartCallback: _restartApp,
                loc: loc,
              );

        return Scaffold(
          body: Center(child: body),
        );
      },
    );
  }

  void _start() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  Future<void> _continueWithSavedColor() async {
    final savedColor =
        await _storageService.getColor() ?? AppConstants.ui.defaultColor;

    if (!mounted) return;

    await Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => HomeScreen(initialColor: savedColor),
      ),
    );
  }

  Future<void> _restartApp() async {
    await _storageService.clearColor();

    if (!mounted) return;

    await Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }
}

class StartButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;

  const StartButton({required this.onPressed, required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onPressed, child: Text(text));
  }
}

class SavedColorActions extends StatelessWidget {
  final VoidCallback continueCallback;
  final VoidCallback restartCallback;
  final AppLocalizations loc;

  const SavedColorActions({
    required this.continueCallback,
    required this.restartCallback,
    required this.loc,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ElevatedButton(
          onPressed: continueCallback,
          child: Text(loc.continueButtonText),
        ),
        ElevatedButton(
          onPressed: restartCallback,
          child: Text(loc.restartButtonText),
        ),
      ],
    );
  }
}
