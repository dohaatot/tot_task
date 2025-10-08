import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tot_task/features/home/presentation/cubit/home_cubit/cubit.dart';
import 'package:tot_task/features/home/presentation/cubit/home_cubit/states.dart';
import 'package:tot_task/features/home/presentation/widgets/product_card.dart';
import 'package:tot_task/features/home/presentation/widgets/product_shimmer.dart';

import '../../../../core/widgets/alert_connection_dialog.dart';

class FlashSaleSection extends StatelessWidget {
  const FlashSaleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeStates>(
      builder: (context, state) {
        final cubit = HomeCubit.get(context);

        if (state is HomeLoading) {
          return _buildGrid(
            itemCount: 4,
            itemBuilder: (context, index) => const ProductShimmer(),
          );
        }

        if (cubit.products.isNotEmpty) {
          final products = cubit.products;
          print(products);
          return _buildGrid(
            itemCount: products.length,
            itemBuilder: (context, index) {
              if (index == products.length - 1) {
                cubit.fetchMoreProducts();
              }
              return ProductCard(product: products[index]);
            },
          );
        }

        if (state is NetworkError) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            showNetworkErrorDialog(context);
          });
        }

        return SliverToBoxAdapter(child: const SizedBox.shrink());
      },
    );
  }

  Widget _buildGrid({
    required int itemCount,
    required Widget Function(BuildContext, int) itemBuilder,
  }) {
    return SliverGrid(
      delegate: SliverChildBuilderDelegate(itemBuilder, childCount: itemCount),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        mainAxisSpacing: 12.h,
        crossAxisSpacing: 12.w,
      ),
    );
  }
}
