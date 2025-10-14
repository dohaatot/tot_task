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
        create: (_) => HomeCubit()..fetchUserData(),
        child: BlocBuilder<HomeCubit, HomeStates>(
          builder: (context, state) {
            final cubit = context.read<HomeCubit>();

            if (state is HomeLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            }

            if (state is HomeError) {
              return Center(child: Text("Error: ${state.message}"));
            }

            final userData = cubit.userData;
            final addresses = cubit.addresses;

            if (userData.isEmpty) {
              return const Center(child: Text("No user data"));
            }

            return Padding(
              padding: EdgeInsets.all(20.w),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _UserHeader(userData: userData),
                    Text(
                      'Addresses',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    verticalSpace(10.h),
                    if (addresses.isEmpty)
                      const Text('No addresses found.')
                    else
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: addresses.length,
                        separatorBuilder: (_, __) =>
                            Divider(color: AppColors.lightGrey),
                        itemBuilder: (context, index) {
                          final address = addresses[index];
                          final isDefault = index == 0;
                          return _AddressTile(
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
          },
        ),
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
            style: Theme.of(context)
                .textTheme
                .titleMedium!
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
    );
  }
}

class _AddressTile extends StatelessWidget {
  final Map<String, dynamic> address;
  final bool isDefault;
  final VoidCallback onTap;

  const _AddressTile({
    required this.address,
    required this.isDefault,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color: isDefault
              ? AppColors.primary.withOpacity(0.1)
              : AppColors.white,
          border: Border.all(
            color: isDefault
                ? AppColors.primary
                : AppColors.lightGrey,
          ),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Row(
          children: [
            Icon(
              Icons.location_on_outlined,
              color: isDefault ? AppColors.primary : Colors.grey,
            ),
            horizontalSpace(10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    address['line1'] ?? 'Unknown address',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight:
                      isDefault ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  Text(
                    '${address['city'] ?? ''}, ${address['countryName'] ?? ''}',
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                ],
              ),
            ),
            if (isDefault)
              const Icon(Icons.push_pin, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}
