import 'package:flutter/material.dart';

class CustomBodyTheme extends ThemeExtension<CustomBodyTheme> {
  final Axis? direction;
  final Widget Function({
    required BuildContext context,
    required String name,
    required double rate,
    required double price,
  })?
  bodyWidget;

  const CustomBodyTheme({this.direction = Axis.horizontal, this.bodyWidget});

  @override
  ThemeExtension<CustomBodyTheme> copyWith({
    Axis? direction,
    final Widget Function({
      required BuildContext context,
      required double rate,
      required String name,
      required double price,
    })?
    cartButton,
  }) {
    return CustomBodyTheme(
      bodyWidget: bodyWidget ?? bodyWidget,
      direction: direction ?? direction,
    );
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
