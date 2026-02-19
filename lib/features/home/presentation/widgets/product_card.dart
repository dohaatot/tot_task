import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tot_task/features/home/presentation/widgets/product_image.dart';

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
    final axis = (cardTheme?.direction ?? Axis.vertical);
    final price =
        ((product['prices'] as List?)?.first['actual']?['amount'] ?? 0)
            .toDouble();

    return Padding(
      padding: cardTheme?.cardPadding ?? EdgeInsets.zero,
      child: Flex(
        direction: axis,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ProductImage(image: product['imgSrc'] ?? ''),
              Positioned(
                bottom: cardTheme?.cartButtonBottom ?? 5,
                right: cardTheme?.cartButtonRight ?? 5,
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
          SizedBox(width: 12.w),
          Expanded(child: ProductDetailes(product: product)),
        ],
      ),
    );
  }
}

class ProductDetailes extends StatelessWidget {
  final Map product;
  const ProductDetailes({required this.product, super.key});

  @override
  Widget build(BuildContext context) {
    final cardTheme = Theme.of(context).extension<CustomCardTheme>();
    final textTheme = Theme.of(context).textTheme;
    final price =
        ((product['prices'] as List?)?.first['actual']?['amount'] ?? 0)
            .toDouble();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 5.h),
        Text(
          product["name"] ?? "No Title",
          style: textTheme.bodyMedium,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 8.h),
        Directionality(
          textDirection: cardTheme?.priceRatingDirection ?? TextDirection.ltr,
          child: PriceAndRating(price: price, rating: product['rating']),
        ),
      ],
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
          name: '',
        ) ??
        _buildDefaultLayout(
          context,
          bodyTheme,
          priceTheme,
          rateTheme,
          currentPrice,
          oldPrice,
          rate,
        );
  }

  Widget _buildDefaultLayout(
    BuildContext context,
    CustomBodyTheme? bodyTheme,
    CustomPriceTheme? priceTheme,
    CustomRateTheme? rateTheme,
    double currentPrice,
    double oldPrice,
    String rate,
  ) {
    return Flex(
      direction: bodyTheme?.direction ?? Axis.horizontal,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,

      children: [
        priceTheme?.priceWidget?.call(
              context: context,
              currentPrice: currentPrice,
              oldPrice: oldPrice,
            ) ??
            _PriceWidget(currentPrice: currentPrice, oldPrice: oldPrice),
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
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "\$${currentPrice.toStringAsFixed(2)}",
          style: textTheme.bodyMedium!.copyWith(color: AppColors.redColor),
        ),
        SizedBox(width: 6.w),
        Text(
          "\$${oldPrice.toStringAsFixed(2)}",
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
      textDirection: cardTheme?.ratingDirection ?? TextDirection.ltr,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star, size: 14, color: AppColors.rateColor),
          SizedBox(width: 2.w),
          Text(rate, style: TextStyle(fontSize: 12.sp)),
        ],
      ),
    );
  }
}
