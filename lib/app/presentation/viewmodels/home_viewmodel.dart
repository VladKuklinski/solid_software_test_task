// ignore_for_file: public_member_api_docs

import 'package:flutter/material.dart';
import 'package:test_task/app/core/constants/app_constants.dart';
import 'package:test_task/app/core/services/random_color_service.dart';
import 'package:test_task/app/core/services/storage_service.dart';

class HomeViewModel extends ChangeNotifier {
  final RandomColorService _colorService = RandomColorService();
  final StorageService _storageService = StorageService();

  Color _backgroundColor = AppConstants.defaultColor;
  Color get backgroundColor => _backgroundColor;

  HomeViewModel({Color? initialColor}) {
    _backgroundColor = initialColor ?? AppConstants.defaultColor;
  }

  Future<void> init() async {
    final savedColor = await _storageService.getColor();
    if (savedColor != null) {
      _backgroundColor = savedColor;
      notifyListeners();
    }
  }

  void changeBackgroundColor() {
    _backgroundColor = _colorService.getRandomColor();
    _storageService.saveColor(_backgroundColor);
    notifyListeners();
  }

  void setInitialColor(Color color) {
    _backgroundColor = color;
    notifyListeners();
  }

  Future<void> resetColor() async {
    _backgroundColor = Colors.white;
    await _storageService.clearColor();
    notifyListeners();
  }
}
