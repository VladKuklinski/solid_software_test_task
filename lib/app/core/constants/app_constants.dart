// ignore_for_file: no_magic_number
import 'package:flutter/material.dart';

class AppConstants {
  static const _Prefs prefs = _Prefs();
  static const _ColorValues colorValues = _ColorValues();
  static const _UI ui = _UI();
  static const _Animation animation = _Animation();

  const AppConstants._();
}

class _Prefs {
  String get backgroundColorKey => 'background_color';

  const _Prefs();
}

class _ColorValues {
  int get fullOpacity => 255;
  int get maxColorValue => 256;
  
  const _ColorValues();
}

class _UI {
  double get fontSize => 18.0;
  Color get defaultColor => Colors.white;

  const _UI();
}

class _Animation {
  Duration get duration => const Duration(milliseconds: 300);
  Curve get curve => Curves.easeInOut;

  const _Animation();
}
