import 'package:flutter/material.dart';
import 'package:tot_task/core/theme/app_colors.dart';

SnackBar  snackBarWidget({required String text ,
  Duration duration = const Duration(seconds: 4),
}) =>
    SnackBar( backgroundColor: Colors.white,
      elevation: 10.0,
      duration: duration,
      shape: Border.all(
          color: AppColors.primary, width: 0.9, style: BorderStyle.solid),
      content: Text(
        text,
        style: const TextStyle(
          color: AppColors.primary,
          fontSize: 16.0,
          fontWeight: FontWeight.bold,
          fontStyle: FontStyle.italic,
          letterSpacing: 1.0,
        ),
        textAlign: TextAlign.center,
      ),

    );