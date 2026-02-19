import 'package:flutter/material.dart';

class CustomFlashSaleTheme extends ThemeExtension<CustomFlashSaleTheme> {
  final Widget Function({
    required BuildContext context,
    required int itemCount,
    required Widget Function(BuildContext, int) itemBuilder,
  })?
  flashSaleSection;

  const CustomFlashSaleTheme({this.flashSaleSection});

  @override
  ThemeExtension<CustomFlashSaleTheme> copyWith({
    final Widget Function({
      required BuildContext context,
      required int itemCount,
      required Widget Function(BuildContext, int) itemBuilder,
    })?
    flashSaleSection,
  }) {
    return CustomFlashSaleTheme(
      flashSaleSection: flashSaleSection ?? this.flashSaleSection,
    );
  }

  @override
  ThemeExtension<CustomFlashSaleTheme> lerp(
    covariant ThemeExtension<CustomFlashSaleTheme>? other,
    double t,
  ) {
    // TODO: implement lerp
    throw UnimplementedError();
  }
}
