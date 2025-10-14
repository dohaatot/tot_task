import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tot_task/core/helpers/spacing_helper.dart';
import 'package:tot_task/core/theme/app_colors.dart';
import 'package:tot_task/core/widgets/arrow_widget.dart';
import 'package:tot_task/features/home/presentation/cubit/home_cubit/cubit.dart';
import 'package:tot_task/features/home/presentation/cubit/home_cubit/states.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile"), leading: const BackArrow()),
      body: BlocProvider(
        create: (context) => HomeCubit()..fetchUserData(),
        child: BlocBuilder<HomeCubit, HomeStates>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is HomeError) {
              return Center(child: Text("Error: ${state.message}"));
            } else {
              final cubit = BlocProvider.of<HomeCubit>(context);
              final userData = cubit.userData;

              return userData == {}
                  ? const Center(child: Text("No user data"))
                  : Padding(
                    padding: EdgeInsets.all(20.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 45.r,
                                backgroundColor: AppColors.primary,
                                child: Icon(
                                  Icons.person,
                                  size: 45.sp,
                                  color: AppColors.white,
                                ),
                              ),
                              verticalSpace(15.h),
                              Text(
                                userData['userName'] ?? 'No Name',
                                style: Theme.of(context).textTheme.titleMedium!
                                    .copyWith(fontSize: 20.sp),
                              ),
                              verticalSpace(3.h),
                              Text(
                                userData['email'] ?? '',
                                style: TextStyle(color: Colors.grey.shade700),
                              ),
                              verticalSpace(15.h),
                            ],
                          ),
                        ),

                        Text(
                          'Addresses',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ],
                    ),
                  );
            }
          },
        ),
      ),
    );
  }

}
