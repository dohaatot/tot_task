import 'package:flutter/material.dart';

class CustomPriceTheme extends ThemeExtension<CustomPriceTheme> {
  final Widget Function({
    required BuildContext context,
    required double currentPrice,
    required double oldPrice,
  })?
  priceWidget;

  const CustomPriceTheme({this.priceWidget});

  @override
  ThemeExtension<CustomPriceTheme> copyWith({
    BoxDecoration? decoration,
    final Widget Function({
      required BuildContext context,
      required double currentPrice,
      required double oldPrice,
    })?
    priceWidget,
  }) {
    return CustomPriceTheme(priceWidget: priceWidget ?? this.priceWidget);
  }

  @override
  ThemeExtension<CustomPriceTheme> lerp(
    covariant ThemeExtension<CustomPriceTheme>? other,
    double t,
  ) {
    // TODO: implement lerp
    throw UnimplementedError();
  }
}
