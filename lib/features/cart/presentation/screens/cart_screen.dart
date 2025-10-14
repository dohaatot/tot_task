import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tot_task/core/helpers/spacing_helper.dart';
import 'package:tot_task/core/theme/app_colors.dart';
import '../../../../core/widgets/arrow_widget.dart';
import '../cart_cubit/cubit.dart';
import '../cart_cubit/states.dart';
import '../widgets/cart_item.dart';
import '../widgets/cart_summery.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cart"),
        centerTitle: true,
        leading: BackArrow(),
      ),
      body: BlocProvider(
        create: (context) => CartCubit()..loadCart(),
        child: BlocConsumer<CartCubit, CartState>(
          listener: (context, state) {},
          builder: (context, state) {
            if (state is CartLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            }

            if (state is CartError) {
              return Center(child: Text(state.message));
            }

            final cubit = CartCubit.get(context);
            final cartItems = cubit.cartItemsList;

            if (cartItems.isEmpty) {
              return const Center(child: Text("Cart is empty"));
            }

            return Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.separated(
                      itemCount: cartItems.length,
                      separatorBuilder: (_, __) => verticalSpace(12.h),
                      itemBuilder: (_, index) {
                        return CartItemRow(item: cartItems[index]);
                      },
                    ),
                  ),
                  verticalSpace(10.h),
                  CartSummary(cartItems: cartItems),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
