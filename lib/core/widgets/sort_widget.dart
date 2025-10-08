import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tot_task/core/helpers/spacing_helper.dart';
import 'package:tot_task/core/theme/app_colors.dart';

class SortWidget extends StatelessWidget {
  final VoidCallback? ascSort;
  final VoidCallback? descSort;

  const SortWidget({required this.ascSort, required this.descSort, super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: ascSort,
          child: Icon(
            Icons.arrow_upward_outlined,
            color: AppColors.primary,
            size: 20,
          ),
        ),
        horizontalSpace(10.w),
        GestureDetector(
          onTap: descSort,
          child: Icon(
            Icons.arrow_downward_outlined,
            color: AppColors.primary,
            size: 20,
          ),
        ),
      ],
    );
  }
}
