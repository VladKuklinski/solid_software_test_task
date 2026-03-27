// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Aplikacja Test Task';

  @override
  String get helloText => 'Cześć!';

  @override
  String get tapToStartText => 'Dotknij, aby rozpocząć';

  @override
  String get continueButtonText => 'Kontynuuj';

  @override
  String get restartButtonText => 'Zacznij od nowa';
}
