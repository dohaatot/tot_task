import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tot_task/core/constant/constants.dart';
import 'package:tot_task/core/helpers/spacing_helper.dart';
import 'package:tot_task/core/theme/app_colors.dart';
import 'package:tot_task/core/widgets/address_tilt.dart';
import 'package:tot_task/features/home/presentation/cubit/home_cubit/cubit.dart';
import 'package:tot_task/features/home/presentation/cubit/home_cubit/states.dart';

class AddressesSelection extends StatelessWidget {
  const AddressesSelection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
      listener: (context, state) {},
      builder: (context, state) {
        final cubit = context.read<HomeCubit>();

        return Padding(
          padding: EdgeInsets.all(20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                  itemCount: addresses.length,
                  separatorBuilder:
                      (_, __) => Divider(color: AppColors.lightGrey),
                  itemBuilder: (context, index) {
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
      },
    );
  }
}
