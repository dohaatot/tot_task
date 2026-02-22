import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:tot_task/core/theme/app_colors.dart';
import 'package:tot_task/core/theme/orders_section_theme.dart';
import 'package:tot_task/core/widgets/arrow_widget.dart';
import 'package:tot_task/features/home/presentation/widgets/order_widget.dart';
import 'package:tot_task/features/order/presentation/cubit/order_cubit.dart';
import 'package:tot_task/features/order/presentation/cubit/order_state.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OrdersSectionTheme>();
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

              return _buildGrid(
                context: context,
                theme: theme ?? OrdersSectionTheme(),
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

                  return OrderWidget(
                    orderNumber: orderNumber,
                    status: status,
                    createdDate: createdDate,
                    sourceName: sourceName,
                    addressLine1: addressLine1,
                    shippingPrice: shippingPrice,
                    totalAmount: totalAmount,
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

Widget _buildGrid({
  required BuildContext context,
  required OrdersSectionTheme theme,
  required int itemCount,
  required Widget Function(BuildContext, int) itemBuilder,
}) {
  return theme.ordersSection?.call(
        context: context,
        itemCount: itemCount,
        itemBuilder: itemBuilder,
      ) ??
      ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 1.h),
        itemCount: itemCount,
        itemBuilder: itemBuilder,
      );
}
