import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tot_task/features/home/presentation/cubit/home_cubit/cubit.dart';
import 'package:tot_task/features/home/presentation/cubit/home_cubit/states.dart';
import 'package:tot_task/features/home/presentation/widgets/product_card.dart';
import 'package:tot_task/features/home/presentation/widgets/product_shimmer.dart';

import '../../../../core/theme/theme_extensions/flash_sale_theme.dart';
import '../../../../core/widgets/alert_connection_dialog.dart';

class FlashSaleSection extends StatelessWidget {
  const FlashSaleSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<CustomFlashSaleTheme>();
    return BlocBuilder<HomeCubit, HomeStates>(
      builder: (context, state) {
        final cubit = HomeCubit.get(context);

        if (state is HomeLoading) {
          return _buildGrid(
            context: context,
            theme: theme ?? CustomFlashSaleTheme(),
            itemCount: 4,
            itemBuilder: (context, index) => const ProductShimmer(),
          );
        }

        if (cubit.products.isNotEmpty) {
          final products = cubit.products;
          return _buildGrid(
            context: context,
            theme: theme ?? CustomFlashSaleTheme(),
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
    required BuildContext context,
    required CustomFlashSaleTheme theme,
    required int itemCount,
    required Widget Function(BuildContext, int) itemBuilder,
  }) {
    return theme.flashSaleSection?.call(
          context: context,
          itemCount: itemCount,
          itemBuilder: itemBuilder,
        ) ??
        SliverGrid(
          delegate: SliverChildBuilderDelegate(
            itemBuilder,
            childCount: itemCount,
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            mainAxisSpacing: 12.h,
            crossAxisSpacing: 12.w,
          ),
        );
  }
}
