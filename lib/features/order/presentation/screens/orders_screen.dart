import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:tot_task/core/helpers/spacing_helper.dart';
import 'package:tot_task/core/theme/app_colors.dart';
import 'package:tot_task/core/widgets/arrow_widget.dart';
import 'package:tot_task/core/widgets/detailes_widget.dart';
import 'package:tot_task/features/order/presentation/cubit/order_cubit.dart';
import 'package:tot_task/features/order/presentation/cubit/order_state.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Orders"),
        centerTitle: true,
        leading: BackArrow(),
      ),
      body: BlocProvider(
        create: (context) => OrderCubit()..fetchOrders(),
        child: BlocBuilder<OrderCubit, OrderState>(
          builder: (context, state) {
            if (state is OrderLoaded) {
              if (state.orders.isEmpty) {
                return const Center(child: Text("No orders found."));
              }

              return ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 1.h),
                itemCount: state.orders.length,
                itemBuilder: (context, index) {
                  final order = state.orders[index];
                  final dynamicProperties =
                      order['dynamicProperties'] as List<dynamic>;

                  final sourceProperty = dynamicProperties.firstWhere(
                    (prop) => prop['name'] == 'orderSource',
                    orElse: () => null,
                  );

                  final sourceName =
                      sourceProperty != null &&
                              sourceProperty['dictionaryItem'] != null
                          ? sourceProperty['dictionaryItem']['name'] ??
                              'Unknown'
                          : 'Unknown';

                  final orderNumber = order['number'] ?? 'N/A';
                  final status = order['status'] ?? 'Unknown';
                  final shippingPrice =
                      order['shippingTotal']?['amount'].toString() ?? '0.0';
                  final totalAmount =
                      order['total']?['amount'].toString() ?? '0.0';
                  final addressLine1 =
                      order['addresses'][0]?['line1'] ?? 'No address';
                  final createdDateRaw = order['createdDate'];
                  final createdDate =
                      createdDateRaw != null
                          ? DateFormat(
                            'yyyy-MM-dd – hh:mm a',
                          ).format(DateTime.parse(createdDateRaw))
                          : 'Unknown';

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
                        Row(
                          children: [
                            Text(
                              "Order ",
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "#$orderNumber",
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            Spacer(),
                            Container (
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.r),
                              ),
                              child: Text(
                                status,
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ),
                          ],
                        ),

                        verticalSpace(12.h),

                        DetailesWidget(
                          icon: Icons.date_range_outlined,
                          value: createdDate,
                        ),
                        verticalSpace(5.h),
                        DetailesWidget(
                          icon: Icons.source_outlined,
                          value: sourceName!,
                        ),
                        verticalSpace(5.h),
                        DetailesWidget(
                          icon: Icons.location_on,
                          value: addressLine1,
                        ),

                        verticalSpace(5.h),
                        DetailesWidget(
                          icon: Icons.local_shipping,
                          value: shippingPrice,
                        ),
                        verticalSpace(5.h),

                        DetailesWidget(
                          icon: Icons.monetization_on_sharp,
                          value: totalAmount,
                        ),
                      ],
                    ),
                  );
                },
              );
            } else if (state is OrderInitial) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            } else {
              return const Center(child: Text("Failed to load orders."));
            }
          },
        ),
      ),
    );
  }
}
