import 'package:flutter/material.dart';

class OrdersSectionTheme extends ThemeExtension<OrdersSectionTheme> {
  final Widget Function({
    required BuildContext context,
    required int itemCount,
    required Widget Function(BuildContext, int) itemBuilder,
  })?
  ordersSection;

  const OrdersSectionTheme({this.ordersSection});

  @override
  ThemeExtension<OrdersSectionTheme> copyWith({
    final Widget Function({
      required BuildContext context,
      required int itemCount,
      required Widget Function(BuildContext, int) itemBuilder,
    })?
    ordersSection,
  }) {
    return OrdersSectionTheme(
      ordersSection: ordersSection ?? this.ordersSection,
    );
  }

  @override
  ThemeExtension<OrdersSectionTheme> lerp(
    covariant ThemeExtension<OrdersSectionTheme>? other,
    double t,
  ) {
    // TODO: implement lerp
    throw UnimplementedError();
  }
}
