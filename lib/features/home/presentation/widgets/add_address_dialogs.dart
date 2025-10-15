import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:tot_task/features/home/presentation/cubit/home_cubit/cubit.dart';
import 'package:tot_task/features/home/presentation/widgets/add_address.dart';

import '../../../../core/theme/app_colors.dart';

void showAddAddressDialog(BuildContext context) {
  final textTheme = Theme.of(context).textTheme;
  final homeCubit = HomeCubit.get(context);

  showDialog(
    context: context,
    builder: (_) => Dialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      child: SizedBox(
        height: 0.45.sh,
        width: 0.8.sw,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Text(
                "Add your new address",
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: AddAddress(homeCubit: homeCubit),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  onPressed: () => GoRouter.of(context).pop(),
                  child: Text(
                    "Cancel",
                    style: textTheme.bodyLarge!.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    GoRouter.of(context).pop();
                    await homeCubit.addAddress();
                  },
                  child: Text(
                    "Confirm",
                    style: textTheme.bodyLarge!.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    ),
  );
}