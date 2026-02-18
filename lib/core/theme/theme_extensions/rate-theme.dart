import 'package:flutter/material.dart';

class CustomRateTheme extends ThemeExtension<CustomRateTheme> {
  final Widget Function({required BuildContext context, required double rate})?
  productRate;

  const CustomRateTheme({this.productRate});

  @override
  ThemeExtension<CustomRateTheme> copyWith({
    BoxDecoration? decoration,
    final Widget Function({
      required BuildContext context,
      required double rate,
    })?
    productRate,
  }) {
    return CustomRateTheme(productRate: productRate ?? this.productRate);
  }

  @override
  ThemeExtension<CustomRateTheme> lerp(
    covariant ThemeExtension<CustomRateTheme>? other,
    double t,
  ) {
    // TODO: implement lerp
    throw UnimplementedError();
  }
}
