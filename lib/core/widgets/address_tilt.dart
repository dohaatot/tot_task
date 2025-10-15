import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tot_task/core/helpers/spacing_helper.dart';
import 'package:tot_task/core/theme/app_colors.dart';

class AddressTile extends StatelessWidget {
  final Map<String, dynamic> address;
  final bool isDefault;
  final VoidCallback onTap;

  const AddressTile({super.key, 
    required this.address,
    required this.isDefault,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color:
              isDefault ? AppColors.primary.withOpacity(0.1) : AppColors.white,
          border: Border.all(
            color: isDefault ? AppColors.primary : AppColors.lightGrey,
          ),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Row(
          children: [
            Icon(
              Icons.location_on_outlined,
              color: isDefault ? AppColors.primary : Colors.grey,
            ),
            horizontalSpace(10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    address['line1'] ?? 'Unknown address',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight:
                          isDefault ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  Text(
                    '${address['city'] ?? ''}, ${address['countryName'] ?? ''}',
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                ],
              ),
            ),
            if (isDefault) const Icon(Icons.push_pin, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}

