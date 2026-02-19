import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tot_task/core/theme/theme_extensions/image_theme.dart';
import 'package:tot_task/features/home/presentation/widgets/product_shimmer.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/theme_extensions/product_card_theme.dart';
import '../../../cart/presentation/cart_cubit/cubit.dart';
import '../../../cart/presentation/cart_cubit/states.dart';

class ProductImage extends StatelessWidget {
  final String? image;
  final String? id;
  const ProductImage({super.key, this.image, this.id});

  @override
  Widget build(BuildContext context) {
    final imageTheme = Theme.of(context).extension<CustomProductImageTheme>();

    final cardTheme = Theme.of(context).extension<CustomCardTheme>();
    return BlocConsumer<CartCubit, CartState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Stack(
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              height: imageTheme?.height ?? 120.h,
              width: imageTheme?.width ?? double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.r),
                color: cardTheme?.cardBackgroundColor,
              ),
              child:
                  (image != '')
                      ? imageTheme?.imageWidget?.call(
                            context: context,
                            image: image ?? '',
                          ) ??
                          Align(
                            alignment: Alignment.center,
                            child: Image.network(
                              image ?? '',
                              fit: imageTheme?.imageBoxFit ?? BoxFit.fill,
                              loadingBuilder: (
                                context,
                                child,
                                loadingProgress,
                              ) {
                                if (loadingProgress == null) return child;
                                return const ProductShimmer();
                              },
                              errorBuilder:
                                  (_, __, ___) =>
                                      const Icon(Icons.broken_image, size: 40),
                            ),
                          )
                      : const Center(child: Icon(Icons.image, size: 40)),
            ),

            if (state is AddToCartCartLoading && state.productId == id) ...[
              Container(
                padding: EdgeInsets.all(8.w),
                height: 120.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    cardTheme?.borderRadius ?? 15.r,
                  ),
                  color: const Color.fromARGB(255, 151, 178, 120),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 35.h),
                child: Center(
                  child: SizedBox(
                    height: 50.h,
                    width: 30.w,
                    child: _CartSlideAnimation(),
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _CartSlideAnimation extends StatefulWidget {
  @override
  State<_CartSlideAnimation> createState() => _CartSlideAnimationState();
}

class _CartSlideAnimationState extends State<_CartSlideAnimation> {
  bool showCheck = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        setState(() {
          showCheck = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child:
          showCheck
              ? Container(
                key: const ValueKey('check'),
                height: 50.h,
                width: 30.w,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.white, width: 2),
                  shape: BoxShape.circle,
                  color: Colors.green,
                ),
                child: Icon(Icons.check, size: 18.sp, color: AppColors.white),
              )
              : Container(
                key: const ValueKey('cart'),
                height: 50.h,
                width: 30.w,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.white, width: 2),
                  shape: BoxShape.circle,
                  color: AppColors.primary,
                ),
                child: Icon(
                  Icons.shopping_cart,
                  size: 15.sp,
                  color: AppColors.white,
                ),
              ),
    );
  }
}
