import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tot_task/core/graphql/sort_keys.dart';
import 'package:tot_task/core/helpers/spacing_helper.dart';
import 'package:tot_task/core/widgets/sort_widget.dart';
import 'package:tot_task/features/cart/presentation/cart_cubit/cubit.dart';
import '../../../../core/theme/theme_cubit/cubit.dart';
import '../../../../core/theme/theme_cubit/states.dart';
import '../../../../core/widgets/app_bar_actions.dart';
import '../../../../core/widgets/title_widget.dart';
import '../cubit/bottom_nav_cubit/cubit.dart';
import '../cubit/bottom_nav_cubit/states.dart';
import '../cubit/home_cubit/cubit.dart';
import '../widgets/app_name.dart';
import '../widgets/bottom_bar_widget.dart';
import '../widgets/categories_widget.dart';
import '../widgets/flash_sale_widget.dart';
import '../widgets/home_banner.dart';
import '../widgets/location_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => HomeCubit()..init()),
        BlocProvider(create: (_) => CartCubit()..loadCart()),
        BlocProvider(create: (_) => BottomNavCubit()),
      ],
      child: const _HomeScreenView(),
    );
  }
}

class _HomeScreenView extends StatelessWidget {
  const _HomeScreenView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: Padding(
        padding: EdgeInsets.all(12.w),
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: const BannerSlider()),
            SliverToBoxAdapter(child: verticalSpace(15.h)),
            SliverToBoxAdapter(
              child: Row(
                children: [
                  const TitleWidget(title: 'Categories'),
                  const Spacer(),
                  SortWidget(
                    ascSort: () => HomeCubit.get(context).fetchCategories(SortKeyes.sortKeyThree),
                    descSort: () => HomeCubit.get(context).fetchCategories(SortKeyes.sortKeyFour),
                  ),
                ],
              ),
            ),
            SliverToBoxAdapter(child: verticalSpace(15.h)),
            const CategoriesGrid(),
            SliverToBoxAdapter(
              child: Row(
                children: [
                  const TitleWidget(title: 'Flash Sale'),
                  const Spacer(),
                  SortWidget(
                    ascSort: () => HomeCubit.get(context).fetchProducts(SortKeyes.sortKeyThree),
                    descSort: () => HomeCubit.get(context).fetchProducts(SortKeyes.sortKeyFour),
                  ),
                ],
              ),
            ),
            SliverToBoxAdapter(child: verticalSpace(15.h)),
            const FlashSaleSection(),
          ],
        ),
      ),
      bottomNavigationBar: BlocBuilder<BottomNavCubit, BottomNavState>(
        builder: (context, state) {
          return CustomBottomBar(
            selectedIndex: state.currentIndex,
            onTap: (index) => context.read<BottomNavCubit>().updateIndex(index),
          );
        },
      ),
    );
  }
}

AppBar _buildAppBar(BuildContext context) {
  return AppBar(
    backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
    surfaceTintColor: Theme.of(context).appBarTheme.surfaceTintColor,
    title: ShimmerAppTitle(fontSize: 22.sp),
    bottom: PreferredSize(
      preferredSize: Size.fromHeight(60.h),
      child: const LocationBar(),
    ),
    actionsIconTheme: Theme.of(context).appBarTheme.actionsIconTheme,
    actions: [
      BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          final cubit = ThemeCubit.get(context);
          return AppBarAction(
            icon: cubit.currentMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode,
            onPressed: cubit.toggleTheme,
          );
        },
      ),
    ],
  );
}
