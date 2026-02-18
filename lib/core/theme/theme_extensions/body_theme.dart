import 'package:flutter/material.dart';

class CustomBodyTheme extends ThemeExtension<CustomBodyTheme> {
  final Axis direction;
  final Widget Function({
    required BuildContext context,
    required double rate,
    required double price,
  })?
  bodyWidget;

  const CustomBodyTheme({this.direction = Axis.horizontal, this.bodyWidget});

  @override
  ThemeExtension<CustomBodyTheme> copyWith({
    BoxDecoration? decoration,
    final Widget Function({
      required BuildContext context,
      required double rate,
    })?
    cartButton,
  }) {
    return CustomBodyTheme(bodyWidget: bodyWidget ?? bodyWidget);
  }

  @override
  ThemeExtension<CustomBodyTheme> lerp(
    covariant ThemeExtension<CustomBodyTheme>? other,
    double t,
  ) {
    // TODO: implement lerp
    throw UnimplementedError();
  }
}
