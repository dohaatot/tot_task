import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tot_task/features/cart/presentation/cart_cubit/cubit.dart';
import 'package:tot_task/features/cart/presentation/cart_cubit/states.dart';
import 'package:tot_task/features/home/presentation/widgets/product_shimmer.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/theme_extensions/body_theme.dart';
import '../../../../core/theme/theme_extensions/price_theme.dart';
import '../../../../core/theme/theme_extensions/product_card_theme.dart';
import '../../../../core/theme/theme_extensions/rate-theme.dart';
import '../../../cart/presentation/widgets/add_to_cart_button.dart';

class ProductCard extends StatelessWidget {
  final Map product;
  const ProductCard({required this.product, super.key});

  @override
  Widget build(BuildContext context) {
    final cardTheme = Theme.of(context).extension<CustomCardTheme>();
    final textTheme = Theme.of(context).textTheme;
    final price =
        ((product['prices'] as List?)?.first['actual']?['amount'] ?? 0)
            .toDouble();

    return Padding(
      padding: cardTheme?.cardPadding ?? EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ProductImage(
                imageUrl: product['imgSrc'] ?? '',
                id: product['id'],
              ),
              Positioned(
                bottom: cardTheme?.cartButtonBottom,
                right: cardTheme?.cartButtonRight,
                left: cardTheme?.cartButtonLeft,
                top: cardTheme?.cartButtonTop,
                child: CartButton(
                  productId: product['id']!,
                  image: product['imgSrc'] ?? '',
                  title: product['name']!,
                  price: price,
                  category: '',
                ),
              ),
            ],
          ),
          SizedBox(height: 5.h),
          Text(
            product["name"] ?? "No Title",
            style: textTheme.bodyMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 4.h),
          Directionality(
            textDirection: cardTheme?.priceRatingDirection ?? TextDirection.ltr,
            child: PriceAndRating(price: price),
          ),
        ],
      ),
    );
  }
}

class ProductImage extends StatelessWidget {
  final String? imageUrl;
  final String? id;
  const ProductImage({super.key, this.imageUrl, this.id});

  @override
  Widget build(BuildContext context) {
    final cardTheme = Theme.of(context).extension<CustomCardTheme>();
    return BlocConsumer<CartCubit, CartState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Stack(
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              height: 120.h,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.r),
                color: cardTheme?.cardBackgroundColor,
              ),
              child:
                  (imageUrl != null && imageUrl != '')
                      ? Image.network(
                        imageUrl!,
                        fit: BoxFit.fill,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const ProductShimmer();
                        },
                        errorBuilder:
                            (_, __, ___) =>
                                const Icon(Icons.broken_image, size: 40),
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

class PriceAndRating extends StatelessWidget {
  final double? price;
  final double? rating;
  const PriceAndRating({super.key, this.price, this.rating});

  @override
  Widget build(BuildContext context) {
    final rateTheme = Theme.of(context).extension<CustomRateTheme>();
    final priceTheme = Theme.of(context).extension<CustomPriceTheme>();
    final bodyTheme = Theme.of(context).extension<CustomBodyTheme>();
    final currentPrice = price ?? 0;
    final oldPrice = currentPrice + currentPrice;
    final rate = (rating ?? 2).toStringAsFixed(1);

    return bodyTheme?.bodyWidget?.call(
          context: context,
          rate: double.parse(rate),
          price: price ?? 0,
        ) ??
        Flex(
          direction: bodyTheme?.direction ?? Axis.horizontal,
          children: [
            priceTheme?.priceWidget?.call(
                  context: context,
                  currentPrice: currentPrice,
                  oldPrice: oldPrice,
                ) ??
                _PriceWidget(currentPrice: currentPrice, oldPrice: oldPrice),
            const Spacer(),
            rateTheme?.productRate?.call(
                  context: context,
                  rate: double.parse(rate),
                ) ??
                _RateWidget(rate: rate),
          ],
        );
  }
}

class _PriceWidget extends StatelessWidget {
  final double currentPrice;
  final double oldPrice;
  const _PriceWidget({required this.currentPrice, required this.oldPrice});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Text(
          "\$$currentPrice",
          style: Theme.of(
            context,
          ).textTheme.bodyMedium!.copyWith(color: AppColors.redColor),
        ),
        SizedBox(width: 6.w),
        Text(
          "\$$oldPrice",
          style: textTheme.bodySmall!.copyWith(
            decoration: TextDecoration.lineThrough,
          ),
        ),
      ],
    );
  }
}

class _RateWidget extends StatelessWidget {
  final String rate;
  const _RateWidget({required this.rate});

  @override
  Widget build(BuildContext context) {
    final cardTheme = Theme.of(context).extension<CustomCardTheme>();
    return Directionality(
      textDirection: cardTheme?.ratingDirection ?? TextDirection.rtl,
      child: Row(
        children: [
          const Icon(Icons.star, size: 14, color: AppColors.rateColor),
          Text(rate, style: TextStyle(fontSize: 12.sp)),
        ],
      ),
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
