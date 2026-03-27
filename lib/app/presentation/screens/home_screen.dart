// ignore_for_file: public_member_api_docs, avoid_non_null_assertion

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_task/app/core/constants/app_constants.dart';
import 'package:test_task/app/presentation/viewmodels/home_viewmodel.dart';
import 'package:test_task/l10n/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  final Color? initialColor;
  const HomeScreen({super.key, this.initialColor});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (_) => HomeViewModel(initialColor: initialColor)..init(),
      child: Consumer<HomeViewModel>(
        builder: (context, vm, _) {
          final loc = AppLocalizations.of(context)!;
          
          return GestureDetector(
            onTap: vm.changeBackgroundColor,
            child: AnimatedContainer(
              duration: AppConstants.animation.duration,
              curve: AppConstants.animation.curve,
              color: vm.backgroundColor,
              child: Center(
                child: Text(
                  loc.helloText,
                  style: TextStyle(
                  fontSize: AppConstants.ui.fontSize,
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
