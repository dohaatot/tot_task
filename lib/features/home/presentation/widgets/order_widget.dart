import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tot_task/core/helpers/spacing_helper.dart';
import 'package:tot_task/core/theme/app_colors.dart';

import '../../../../core/theme/order_header_theme.dart';
import '../../../../core/widgets/detailes_widget.dart';

class OrderWidget extends StatelessWidget {
  final String orderNumber;
  final String status;
  final String createdDate;
  final String? sourceName;
  final String addressLine1;
  final String shippingPrice;
  final String totalAmount;

  const OrderWidget({
    super.key,
    required this.orderNumber,
    required this.status,
    required this.createdDate,
    this.sourceName,
    required this.addressLine1,
    required this.shippingPrice,
    required this.totalAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.1),
            blurRadius: 8.r,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OrderHeaderWidget(orderNumber: orderNumber, status: status),
          verticalSpace(12.h),

          DetailesWidget(icon: Icons.date_range_outlined, value: createdDate),
          verticalSpace(5.h),
          DetailesWidget(icon: Icons.source_outlined, value: sourceName!),
          verticalSpace(5.h),
          DetailesWidget(icon: Icons.location_on, value: addressLine1),

          verticalSpace(5.h),
          DetailesWidget(icon: Icons.local_shipping, value: shippingPrice),
          verticalSpace(5.h),

          DetailesWidget(icon: Icons.monetization_on_sharp, value: totalAmount),
        ],
      ),
    );
  }
}

class OrderHeaderWidget extends StatelessWidget {
  final String orderNumber;
  final String status;
  const OrderHeaderWidget({
    super.key,
    required this.orderNumber,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<CustomHeaderTheme>();
    return theme?.orderHeader?.call(
          context: context,
          orderNumber: orderNumber,
          status: status,
        ) ??
        Flex(
          direction: theme?.direction ?? Axis.horizontal,
          children: [
            Row(
              children: [
                Text(
                  "Order ",
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                theme?.direction == Axis.horizontal || theme?.direction == null
                    ? Text(
                      "#$orderNumber",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    )
                    : Expanded(
                      child: Text(
                        "#$orderNumber",
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
              ],
            ),
            theme?.direction == Axis.horizontal || theme?.direction == null
                ? Spacer()
                : verticalSpace(10.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),

              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                status,
                style: Theme.of(
                  context,
                ).textTheme.labelSmall?.copyWith(fontSize: 12.sp),
              ),
            ),
          ],
        );
  }
}
