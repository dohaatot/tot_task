import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:tot_task/features/cart/presentation/widgets/add_address.dart';
import '../../../../core/theme/app_colors.dart';
import '../cart_cubit/cubit.dart';
import 'cart_summery.dart';

void showCheckoutDialog(BuildContext context, CartCubit cubit) {
  final textTheme = Theme.of(context).textTheme;
  final cartCubit = CartCubit.get(context);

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
                    "Add your address first",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: AddCartAddress(cartCubit: cartCubit),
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
                        await cubit.addAddress();
                        GoRouter.of(context).pop();
                        // _showSuccessDialog(context, cubit);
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

void showSuccessDialog(BuildContext context, CartCubit cubit) {
  final textTheme = Theme.of(context).textTheme;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder:
        (_) => AlertDialog(
          title: Text("Order Successful!", style: textTheme.titleLarge),
          content: Text(
            "Your order has been placed successfully.\n\nTotal: ${formatPrice(cubit.totalPrice)}",
            style: textTheme.bodyMedium,
          ),
          actions: [
            TextButton(
              onPressed: () {
                GoRouter.of(context).goNamed('home');
                cubit.clearCart();
              },
              child: Text(
                "OK",
                style: textTheme.bodyLarge!.copyWith(color: AppColors.primary),
              ),
            ),
          ],
        ),
  );
}
