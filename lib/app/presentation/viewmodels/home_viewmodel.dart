// ignore_for_file: public_member_api_docs

import 'package:flutter/material.dart';
import 'package:test_task/app/core/constants/app_constants.dart';
import 'package:test_task/app/core/services/random_color_service.dart';
import 'package:test_task/app/core/services/storage_service.dart';

class HomeViewModel extends ChangeNotifier {
  final RandomColorService _colorService;
  final StorageService _storageService;
  Color _backgroundColor;
  Color get backgroundColor => _backgroundColor;

  HomeViewModel({
    Color? initialColor,
    RandomColorService? colorService,
    StorageService? storageService,
  })  : _colorService = colorService ?? RandomColorService(),
        _storageService = storageService ?? StorageService(),
        _backgroundColor = initialColor ?? AppConstants.ui.defaultColor;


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
    if (_backgroundColor == color) return;

    _backgroundColor = color;
    notifyListeners();
  }

  Future<void> resetColor() async {
    await _storageService.clearColor();
    setInitialColor(AppConstants.ui.defaultColor);
  }
}
