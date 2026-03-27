// ignore_for_file: public_member_api_docs

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_task/app/core/constants/app_constants.dart';

class StorageService {
  static final _keyBackgroundColor = AppConstants.prefs.backgroundColorKey;

  Future<void> saveColor(Color color) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyBackgroundColor, color.toARGB32());
  }

  Future<Color?> getColor() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getInt(_keyBackgroundColor);
    if (value != null) {
      return Color(value);
    }

    return null;
  }

  Future<void> clearColor() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyBackgroundColor);
  }
}
