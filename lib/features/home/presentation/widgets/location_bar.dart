import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tot_task/features/home/presentation/widgets/typing_widget.dart';

import '../../../../core/helpers/spacing_helper.dart';
import '../../../../core/theme/app_colors.dart';

class LocationBar extends StatelessWidget {
  const LocationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
      child: Container(
        height: 40.h,
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.lightGrey),
          borderRadius: BorderRadius.circular(25.r),
        ),
        child: Row(
          children: [
            _locationIcon(context),
            horizontalSpace(10.w),
            _locationText(textTheme),
            const Spacer(),
            //DefaultButton(title: 'Change', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}

Widget _locationIcon(BuildContext context) {
  return const Icon(Iconsax.search_normal, color: AppColors.black, size: 20);
}

Widget _locationText(TextTheme textTheme) {
  return Flexible(
    child: Row(
      children: [
        Text('Search For : ', style: textTheme.bodySmall),
        Flexible(child: TypingTextAnimation()),
      ],
    ),
  );
}
