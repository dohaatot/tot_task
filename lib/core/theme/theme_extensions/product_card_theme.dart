import 'package:flutter/material.dart';

class CustomCardTheme extends ThemeExtension<CustomCardTheme> {
  final Color primaryColor;
  final Color iconColor;
  final double borderRadius;
  final TextStyle cardTitleStyle;
  final Color cardBackgroundColor;
  final EdgeInsets cardPadding;
  final double? cartButtonTop;
  final double? cartButtonBottom;
  final double? cartButtonLeft;
  final double? cartButtonRight;
  final TextDirection? priceRatingDirection;
  final TextDirection? priceDirection;
  final TextDirection? ratingDirection;
  final Axis? direction;
  final Widget Function(BuildContext, String, String, String, double)?
  cartButton;

  const CustomCardTheme({
    required this.primaryColor,
    required this.iconColor,
    required this.borderRadius,
    required this.cardTitleStyle,
    required this.cardBackgroundColor,
    required this.cardPadding,
    this.cartButtonTop,
    this.cartButtonBottom,
    this.cartButtonLeft,
    this.cartButtonRight,
    this.priceDirection,
    this.ratingDirection,
    this.priceRatingDirection,
    this.cartButton,
    this.direction,
  });

  @override
  ThemeExtension<CustomCardTheme> copyWith({
    Color? primaryColor,
    Color? iconColor,
    double? borderRadius,
    TextStyle? cardTitleStyle,
    Color? cardBackgroundColor,
    EdgeInsets? cardPadding,
    double? cartButtonTop,
    double? cartButtonBottom,
    double? cartButtonLeft,
    double? cartButtonRight,
    TextDirection? priceDirection,
    TextDirection? ratingDirection,
    TextDirection? priceRatingDirection,
    Widget Function(BuildContext, String, String, String, double)? cartButton,
    Axis? direction,
  }) {
    return CustomCardTheme(
      primaryColor: primaryColor ?? this.primaryColor,
      iconColor: iconColor ?? this.iconColor,
      borderRadius: borderRadius ?? this.borderRadius,
      cardTitleStyle: cardTitleStyle ?? this.cardTitleStyle,
      cardBackgroundColor: cardBackgroundColor ?? this.cardBackgroundColor,
      cardPadding: cardPadding ?? this.cardPadding,
      cartButtonTop: cartButtonTop,
      cartButtonBottom: cartButtonBottom,
      cartButtonLeft: cartButtonLeft,
      cartButtonRight: cartButtonRight,
      priceRatingDirection: priceRatingDirection,
      priceDirection: priceDirection,
      ratingDirection: ratingDirection,
      cartButton: cartButton,
      direction: direction,
    );
  }

  @override
  ThemeExtension<CustomCardTheme> lerp(
    covariant ThemeExtension<CustomCardTheme>? other,
    double t,
  ) {
    // TODO: implement lerp
    throw UnimplementedError();
  }
}
