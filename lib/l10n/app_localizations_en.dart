// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Test Task App';

  @override
  String get helloText => 'Hello there';

  @override
  String get tapToStartText => 'Tap to start';

  @override
  String get continueButtonText => 'Continue';

  @override
  String get restartButtonText => 'Start from scratch';
}
