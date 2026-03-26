// ignore_for_file: public_member_api_docs

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_task/app/core/constants/app_constants.dart';
import 'package:test_task/app/presentation/viewmodels/home_viewmodel.dart';

class HomeScreen extends StatelessWidget {
  final Color? initialColor;
  const HomeScreen({super.key, this.initialColor});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (_) => HomeViewModel(initialColor: initialColor)..init(),
      child: Consumer<HomeViewModel>(
        builder: (_, vm, _) {
          return GestureDetector(
            onTap: vm.changeBackgroundColor,
            child: AnimatedContainer(
              duration: AppConstants.animationDuration,
              curve: AppConstants.animationCurve,
              color: vm.backgroundColor,
              child: const Center(
                child: Text(
                 AppConstants.helloText,
                  style: TextStyle(
                  fontSize: AppConstants.fontSize,
                  fontWeight: FontWeight.bold,
                  color: Colors.black
                 ),
               ),
              ),
            ),
          );
        },
      ),
    );
  }
}
