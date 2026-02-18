import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tot_task/core/assets/app_assets.dart';
import 'package:tot_task/core/helpers/spacing_helper.dart';
import 'package:tot_task/core/theme/app_colors.dart';
import 'package:tot_task/core/widgets/default_button.dart';
import 'package:tot_task/features/home/domain/models/banner-model.dart';

class BannerSlider extends StatefulWidget {
  const BannerSlider({super.key});

  @override
  State<BannerSlider> createState() => _BannerSliderState();
}

class _BannerSliderState extends State<BannerSlider> {
  int _currentIndex = 0;

  final List<ItemModel> items = [
    ItemModel(
      imagePath: AppAssets.banner1,
      title: 'First Item',
      subtitle: 'This is the first item',
    ),
    ItemModel(
      imagePath: AppAssets.banner2,
      title: 'Second Item',
      subtitle: 'This is the second item',
    ),
    ItemModel(
      imagePath: AppAssets.banner3,
      title: 'Third Item',
      subtitle: 'This is the third item',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: AppColors.lightGrey,
      ),
      width: double.infinity,
      child: Padding(
        padding: EdgeInsets.all(10.w),
        child: Stack(
          alignment: Alignment.center,
          children: [
            CarouselSlider(
              options: CarouselOptions(
                height: 100.h,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 1.0,
                aspectRatio: 16 / 9,
                onPageChanged: (index, reason) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
              ),
              items:
                  items.map((item) {
                    return Padding(
                      padding: EdgeInsets.only(left: 160.w),
                      child: Image.asset(
                        item.imagePath,
                        height: 100.h,
                        fit: BoxFit.fitHeight,
                      ),
                    );
                  }).toList(),
            ),

            Positioned(
              top: 0,
              left: 0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder:
                        (child, animation) =>
                            FadeTransition(opacity: animation, child: child),
                    child: Column(
                      key: ValueKey(items[_currentIndex].title),
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          items[_currentIndex].title,
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          items[_currentIndex].subtitle,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.grey,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  verticalSpace(20.h),
                  DefaultButton(title: 'Get The offer', onPressed: () {}),
                ],
              ),
            ),

            Positioned(
              bottom: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children:
                    items.asMap().entries.map((entry) {
                      bool isActive = _currentIndex == entry.key;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: EdgeInsets.symmetric(horizontal: 3.w),
                        width: 30.w,
                        height: 3.w,
                        decoration: BoxDecoration(
                          color: isActive ? AppColors.primary : AppColors.grey,
                          borderRadius: BorderRadius.circular(3.r),
                        ),
                      );
                    }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
