import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:tot_task/core/helpers/cache_helper.dart';
import 'package:tot_task/core/widgets/address_selection_widget.dart';

import '../../../../core/theme/app_colors.dart';
import '../cart_cubit/cubit.dart';

void showCartAddressDialog(BuildContext context, CartCubit cubit) {
  final textTheme = Theme.of(context).textTheme;

  showDialog(
    context: context,
    builder:
        (_) => Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
          child: SizedBox(
            height: 0.6.sh,
            width: 0.8.sw,
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Text(
                    "Select your address first",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: AddressesSelection(),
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
                        final shippmentId = await CacheHelper.getData(
                          key: 'shippmentId',
                        );
                        print('shippmentId: $shippmentId');
                        shippmentId != null
                            ? await cubit.updateAddress()
                            : await cubit.addAddress();
                        GoRouter.of(context).pop();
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
