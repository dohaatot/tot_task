import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tot_task/core/theme/order_header_theme.dart';

import 'app_colors.dart';
import 'orders_section_theme.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    extensions: <ThemeExtension>[
      CustomHeaderTheme(direction: Axis.vertical),
      OrdersSectionTheme(
        ordersSection:
            ({required context, required itemCount, required itemBuilder}) =>
                GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: itemCount,
                  itemBuilder: itemBuilder,
                  padding: EdgeInsets.all(12),
                ),
      ),

      //   CustomProductImageTheme(width: 120.w, height: 120.h),
      //   CustomFlashSaleTheme(
      //     flashSaleSection:
      //         ({required context, required itemCount, required itemBuilder}) =>
      //             SliverList(
      //               delegate: SliverChildBuilderDelegate((context, index) {
      //                 return AspectRatio(
      //                   aspectRatio: 2.5,
      //                   child: itemBuilder(context, index),
      //                 );
      //               }, childCount: itemCount),
      //             ),
      //   ),

      //   CustomBodyTheme(direction: Axis.vertical),
      //   CustomPriceTheme(
      //     priceWidget:
      //         ({required context, required currentPrice, required oldPrice}) =>
      //             Row(
      //               mainAxisSize: MainAxisSize.min,
      //               children: [
      //                 Text(
      //                   "\$$currentPrice",
      //                   style: Theme.of(context).textTheme.bodyMedium!.copyWith(
      //                     color: AppColors.redColor,
      //                     decoration: TextDecoration.overline,
      //                   ),
      //                 ),
      //                 SizedBox(width: 6.w),
      //                 Text(
      //                   "\$$oldPrice",
      //                   style: Theme.of(context).textTheme.bodySmall!.copyWith(
      //                     decoration: TextDecoration.lineThrough,
      //                   ),
      //                 ),
      //               ],
      //             ),
      //   ),

      //   CustomRateTheme(
      //     productRate:
      //         ({required context, required rate}) => Row(
      //           mainAxisSize: MainAxisSize.min,
      //           children: [
      //             for (int i = 0; i < rate; i++)
      //               Icon(Icons.star, color: AppColors.rateColor),
      //             for (int i = 0; i < 5 - rate; i++)
      //               const Icon(Icons.star, color: AppColors.grey),
      //           ],
      //         ),
      //   ),
      //   CustomCartButtonTheme(
      //     cartButton:
      //         ({
      //           required BuildContext context,
      //           required String productId,
      //           required String title,
      //           required String category,
      //           required String image,
      //           required double price,
      //           required VoidCallback onPressed,
      //         }) => IconButton(onPressed: onPressed, icon: const Icon(Icons.add)),

      //     // decoration: BoxDecoration(
      //     //   shape: BoxShape.circle,
      //     //   color: AppColors.white,
      //     //   boxShadow: [
      //     //     BoxShadow(
      //     //       blurStyle: BlurStyle.outer,
      //     //       color: Colors.grey.withOpacity(0.5),
      //     //       spreadRadius: 1,
      //     //       blurRadius: 1,
      //     //       offset: const Offset(0, 1),
      //     //     ),
      //     //   ],
      //     // ),
      //   ),
      //   CustomCardTheme(
      //     direction: Axis.horizontal,
      //     borderRadius: 15,
      //     cardBackgroundColor: AppColors.lightGrey,
      //     cardPadding: const EdgeInsets.all(15),
      //     cardTitleStyle: const TextStyle(
      //       color: AppColors.black,
      //       fontSize: 16,
      //       fontWeight: FontWeight.w600,
      //     ),
      //     iconColor: AppColors.primary,
      //     primaryColor: AppColors.primary,
      //     cartButtonBottom: 10,
      //     cartButtonRight: 10,
      //     priceRatingDirection: TextDirection.rtl,
      //     ratingDirection: TextDirection.ltr,
      //     // cartButton: (context, productId, image, title, price) {
      //     //   return Container(
      //     //     decoration: BoxDecoration(
      //     //       shape: BoxShape.circle,
      //     //       boxShadow: [
      //     //         BoxShadow(
      //     //           blurStyle: BlurStyle.outer,
      //     //           color: Colors.grey.withOpacity(0.5),
      //     //           spreadRadius: 1,
      //     //           blurRadius: 1,
      //     //           offset: const Offset(0, 1),
      //     //         ),
      //     //       ],
      //     //     ),
      //     //     child: CartButton(
      //     //       productId: productId,
      //     //       image: image,
      //     //       title: title,
      //     //       price: price,
      //     //       category: '',
      //     //     ),
      //     //   );
      //     //  },
      //   ),
    ],
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.white,
    colorScheme: const ColorScheme.light().copyWith(
      surface: AppColors.lightGrey,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      titleTextStyle: TextStyle(
        color: AppColors.black,
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
      ),
      actionsPadding: EdgeInsets.all(5.w),
      actionsIconTheme: const IconThemeData(color: AppColors.black),
      iconTheme: const IconThemeData(color: Colors.black),
    ),

    textSelectionTheme: TextSelectionThemeData(
      cursorColor: AppColors.primary,
      selectionColor: AppColors.primary.withOpacity(0.3),
      selectionHandleColor: AppColors.primary,
    ),
    inputDecorationTheme: InputDecorationTheme(
      labelStyle: TextStyle(color: AppColors.primary, fontSize: 14),
      hintStyle: TextStyle(color: AppColors.grey, fontSize: 12.sp),
      hoverColor: AppColors.primary,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
        borderSide: BorderSide(color: AppColors.primary, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
        borderSide: BorderSide(color: AppColors.primary, width: 2),
      ),
    ),

    dividerColor: AppColors.dividerLight,
    textTheme: TextTheme(
      bodyLarge: TextStyle(
        color: AppColors.black,
        fontSize: 16.sp,
        fontWeight: FontWeight.bold,
      ),
      bodyMedium: TextStyle(
        color: AppColors.black,
        fontSize: 14.sp,
        fontWeight: FontWeight.bold,
      ),
      titleLarge: TextStyle(
        color: AppColors.primary,
        fontSize: 18.sp,
        fontWeight: FontWeight.w500,
      ),
      bodySmall: TextStyle(color: AppColors.grey, fontSize: 12.sp),
      labelSmall: TextStyle(
        color: Colors.white,
        fontSize: 14.sp,
        fontWeight: FontWeight.bold,
      ),
    ),

    iconTheme: const IconThemeData(color: AppColors.textSecondaryLight),
    badgeTheme: BadgeThemeData(
      backgroundColor: AppColors.redColor,
      textColor: AppColors.white,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.darkBackground,
      backgroundColor: AppColors.white,
      type: BottomNavigationBarType.fixed,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.lightSelectedItem,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25.r),
        ),
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.darkBackground,

    colorScheme: const ColorScheme.dark().copyWith(surface: AppColors.grey),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.darkBackground,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
      ),
      actionsPadding: EdgeInsets.all(5.w),
      actionsIconTheme: const IconThemeData(color: AppColors.white),
      iconTheme: const IconThemeData(color: AppColors.white),
    ),

    inputDecorationTheme: InputDecorationTheme(
      labelStyle: TextStyle(color: AppColors.black),
      hintStyle: TextStyle(color: AppColors.grey, fontSize: 12.sp),
      hoverColor: AppColors.black,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
        borderSide: BorderSide(color: AppColors.black, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
        borderSide: BorderSide(color: AppColors.black, width: 2),
      ),
    ),
    dividerColor: AppColors.dividerDark,
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: AppColors.textPrimaryDark, fontSize: 16.sp),
      bodyMedium: TextStyle(color: AppColors.white, fontSize: 14.sp),
      titleLarge: TextStyle(
        color: AppColors.textPrimaryDark,
        fontSize: 18.sp,
        fontWeight: FontWeight.w500,
      ),
      bodySmall: TextStyle(color: AppColors.grey, fontSize: 12.sp),
      labelSmall: TextStyle(
        color: Colors.white,
        fontSize: 14.sp,
        fontWeight: FontWeight.bold,
      ),
    ),
    iconTheme: const IconThemeData(color: AppColors.textSecondaryDark),
    badgeTheme: BadgeThemeData(
      backgroundColor: AppColors.redColor,
      textColor: Colors.white,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.white,
      backgroundColor: AppColors.darkBackground,
      type: BottomNavigationBarType.fixed,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25.r),
        ),
      ),
    ),
  );
}
