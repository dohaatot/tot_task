import 'package:flutter/material.dart';

class CustomHeaderTheme extends ThemeExtension<CustomHeaderTheme> {
  final Axis? direction;
  final Widget Function({
    required BuildContext context,
    required String orderNumber,
    required String status,
  })?
  orderHeader;

  const CustomHeaderTheme({this.direction, this.orderHeader});

  @override
  ThemeExtension<CustomHeaderTheme> copyWith({
    Axis? direction,
    final Widget Function({
      required BuildContext context,
      required String orderNumber,
      required String status,
    })?
    orderHeader,
  }) {
    return CustomHeaderTheme(
      orderHeader: orderHeader ?? this.orderHeader,
      direction: direction ?? this.direction,
    );
  }

  @override
  ThemeExtension<CustomHeaderTheme> lerp(
    covariant ThemeExtension<CustomHeaderTheme>? other,
    double t,
  ) {
    // TODO: implement lerp
    throw UnimplementedError();
  }
}
