import 'package:flutter/material.dart';

class CustomCartButtonTheme extends ThemeExtension<CustomCartButtonTheme> {
  final BoxDecoration? decoration;
  final Widget Function({
    required BuildContext context,
    required String productId,
    required String title,
    required String category,
    required String image,
    required double price,
    required VoidCallback onPressed,
  })?
  cartButton;

  const CustomCartButtonTheme({this.decoration, this.cartButton});

  @override
  ThemeExtension<CustomCartButtonTheme> copyWith({
    BoxDecoration? decoration,
    final Widget Function({
      required BuildContext context,
      required String productId,
      required String title,
      required String category,
      required String image,
      required double price,
      required VoidCallback onPressed,
    })?
    cartButton,
  }) {
    return CustomCartButtonTheme(
      decoration: decoration ?? this.decoration,
      cartButton: cartButton ?? this.cartButton,
    );
  }

  @override
  ThemeExtension<CustomCartButtonTheme> lerp(
    covariant ThemeExtension<CustomCartButtonTheme>? other,
    double t,
  ) {
    // TODO: implement lerp
    throw UnimplementedError();
  }
}
