import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tot_task/core/widgets/arrow_widget.dart';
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
              return ListView.builder(
                itemCount: state.orders.length,
                itemBuilder:
                    (context, index) => ListTile(
                      title: Text("Order ${state.orders[index]['id']}"),
                    ),
              );
            } else if (state is OrderInitial) {
              return const Center(child: CircularProgressIndicator());
            } else {
              return const Center(child: Text("No orders found."));
            }
          },
        ),
      ),
    );
  }
}
