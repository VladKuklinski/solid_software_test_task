// ignore_for_file: public_member_api_docs

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:test_task/app/core/constants/app_constants.dart';

class RandomColorService {
  final Random _random = Random();

  Color getRandomColor() {
    return Color.fromARGB(
      AppConstants.fullOpacity,
      _random.nextInt(AppConstants.maxColorValue),
      _random.nextInt(AppConstants.maxColorValue),
      _random.nextInt(AppConstants.maxColorValue),
    );
  }
}
