import 'package:flutter/material.dart';

class CustomProductImageTheme extends ThemeExtension<CustomProductImageTheme> {
  final double? height;
  final double? width;
  final BoxFit? imageBoxFit;
  final Widget Function({required BuildContext context, required String image})?
  imageWidget;

  const CustomProductImageTheme({
    this.imageWidget,
    this.imageBoxFit,
    this.height,
    this.width,
  });

  @override
  ThemeExtension<CustomProductImageTheme> copyWith({
    double? height,
    double? width,
    BoxFit? imageBoxFit,
    final Widget Function({
      required BuildContext context,
      required String image,
    })?
    imageWidget,
  }) {
    return CustomProductImageTheme(
      height: height ?? this.height,
      width: width ?? this.width,
      imageWidget: imageWidget ?? this.imageWidget,
      imageBoxFit: imageBoxFit ?? this.imageBoxFit,
    );
  }

  @override
  ThemeExtension<CustomProductImageTheme> lerp(
    covariant ThemeExtension<CustomProductImageTheme>? other,
    double t,
  ) {
    // TODO: implement lerp
    throw UnimplementedError();
  }
}
