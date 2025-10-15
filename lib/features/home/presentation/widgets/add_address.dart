import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tot_task/core/helpers/spacing_helper.dart';
import 'package:tot_task/core/widgets/form_field.dart';
import 'package:tot_task/features/home/presentation/cubit/home_cubit/cubit.dart';

class AddAddress extends StatelessWidget {
  final HomeCubit homeCubit;
  const AddAddress({required this.homeCubit, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('City'),
        DefaultFormField(
          controller: homeCubit.cityController,
          action: TextInputAction.next,
          validate: (value) {
            if (value!.isEmpty) {
              return 'City must not be empty';
            }
            return null;
          },
          label: 'City',
          prefixIcon: (Icons.location_city),
          type: TextInputType.name,
        ),
        verticalSpace(12.h),

        Text('Country'),
        DefaultFormField(
          controller: homeCubit.countryController,
          action: TextInputAction.next,
          validate: (value) {
            if (value!.isEmpty) {
              return 'Country must not be empty';
            }
            return null;
          },
          label: 'Country',
          prefixIcon: (Icons.public),
          type: TextInputType.name,
        ),
        verticalSpace(12.h),

        Text('Address'),
        DefaultFormField(
          controller: homeCubit.addressController,
          action: TextInputAction.done,
          validate: (value) {
            if (value!.isEmpty) {
              return 'Address must not be empty';
            }
            return null;
          },
          label: 'Address',
          prefixIcon: (Icons.home),
          type: TextInputType.streetAddress,
        ),
      ],
    );
  }
}
