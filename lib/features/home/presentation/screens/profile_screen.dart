import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tot_task/core/helpers/spacing_helper.dart';
import 'package:tot_task/core/theme/app_colors.dart';
import 'package:tot_task/core/widgets/address_tilt.dart';
import 'package:tot_task/core/widgets/arrow_widget.dart';
import 'package:tot_task/features/home/presentation/cubit/home_cubit/cubit.dart';
import 'package:tot_task/features/home/presentation/cubit/home_cubit/states.dart';
import 'package:tot_task/features/home/presentation/widgets/add_address_dialogs.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile"), leading: const BackArrow()),
      body: BlocConsumer<HomeCubit, HomeStates>(
        listener: (context, state) {},
        builder: (context, state) {
          final cubit = context.read<HomeCubit>();

          if (state is ProfileLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          if (state is ProfileError) {
            return Center(child: Text("Error: ${state.message}"));
          }

          if (state is ProfileLoaded) {
            final userData = state.userData;
            final addresses = state.addresses;
            return Padding(
              padding: EdgeInsets.all(20.w),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _UserHeader(userData: userData),
                    verticalSpace(20.h),
                    Row(
                      children: [
                        Text(
                          'Addresses',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const Spacer(),
                        Text(
                          'Tap to set default',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                    verticalSpace(10.h),

                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: addresses.length + 1,
                      separatorBuilder:
                          (_, __) => Divider(color: AppColors.lightGrey),
                      itemBuilder: (context, index) {
                        if (index == addresses.length) {
                          return _AddAddressTile(
                            onTap: () => showAddAddressDialog(context),
                          );
                        }

                        final address = addresses[index];
                        final isDefault = index == 0;

                        return AddressTile(
                          address: address,
                          isDefault: isDefault,
                          onTap: () => cubit.setDefaultAddress(index),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          }

          WidgetsBinding.instance.addPostFrameCallback((_) {
            cubit.fetchUserData();
          });

          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        },
      ),
    );
  }
}

class _UserHeader extends StatelessWidget {
  final Map<dynamic, dynamic> userData;

  const _UserHeader({required this.userData});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          CircleAvatar(
            radius: 45.r,
            backgroundColor: AppColors.primary,
            child: Icon(Icons.person, size: 45.sp, color: AppColors.white),
          ),
          verticalSpace(15.h),
          Text(
            userData['userName'] ?? 'No Name',
            style: Theme.of(
              context,
            ).textTheme.titleMedium!.copyWith(fontSize: 20.sp),
          ),
          verticalSpace(3.h),
          Text(
            userData['email'] ?? '',
            style: TextStyle(color: Colors.grey.shade700),
          ),
          verticalSpace(15.h),
        ],
      ),
    );
  }
}

class _AddAddressTile extends StatelessWidget {
  final VoidCallback onTap;

  const _AddAddressTile({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 15.h),
          margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.lightGrey),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_location_alt_outlined, color: AppColors.primary),
              horizontalSpace(8.w),
              Text(
                "Add Address",
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
