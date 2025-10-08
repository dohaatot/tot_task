import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../cubit/home_cubit/cubit.dart';
import '../cubit/home_cubit/states.dart';
import 'categories_shimmer.dart';

class CategoriesGrid extends StatelessWidget {
  const CategoriesGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeStates>(
      builder: (context, state) {
        final cubit = HomeCubit.get(context);
        if (state is HomeError) {
          return Center(child: Text("Error: ${state.message}"));
        } else if (state is HomeLoading) {
          return SliverToBoxAdapter(
            child: SizedBox(
              height: 90.h,
              child: ListView.separated(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 5,
                separatorBuilder: (_, __) => SizedBox(width: 12.w),
                itemBuilder: (_, index) {
                  return SizedBox(width: 80.w, child: const CategoryShimmer());
                },
              ),
            ),
          );
        } else if (state is HomeCategoriesLoaded ||
            cubit.categories.isNotEmpty) {
          final categories = cubit.categories;

          return SliverToBoxAdapter(
            child: SizedBox(
              height: 90.h,
              child: ListView.separated(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: categories.length,
                separatorBuilder: (_, __) => SizedBox(width: 12.w),
                itemBuilder: (_, index) {
                  if (index == categories.length - 1) {
                    cubit.fetchMoreCategories();
                  }
                  return SizedBox(
                    width: 80.w,
                    child: _BrandItem(category: categories[index]),
                  );
                },
              ),
            ),
          );
        }
        return SliverToBoxAdapter(child: const SizedBox.shrink());
      },
    );
  }
}

class _BrandItem extends StatelessWidget {
  final Map<String, dynamic> category;
  const _BrandItem({required this.category});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 28.r,
          backgroundColor: Theme.of(context).colorScheme.surface,
          child:
              (category['imgSrc'] == null)
                  ? const Icon(Icons.store, size: 30, color: AppColors.black)
                  : Image.network(category['imgSrc']),
        ),
        SizedBox(height: 6.h),
        Text(
          category['name'],
          style: textTheme.bodySmall,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
