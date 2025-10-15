import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tot_task/core/helpers/spacing_helper.dart';
import 'package:tot_task/core/widgets/form_field.dart';
import 'package:tot_task/features/cart/presentation/cart_cubit/cubit.dart';

class AddCartAddress extends StatelessWidget {
  final CartCubit cartCubit;
  const AddCartAddress({required this.cartCubit, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('First Name'),
        DefaultFormField(
          controller: cartCubit.firstNameController,
          action: TextInputAction.next,
          validate: (value) {
            if (value!.isEmpty) {
              return 'First Name must not be empty';
            }
            return null;
          },
          label: 'First Name',
          prefixIcon: Icons.person,
          type: TextInputType.name,
        ),
        verticalSpace(12.h),

        Text('Last Name'),
        DefaultFormField(
          controller: cartCubit.lastNameController,
          action: TextInputAction.next,
          validate: (value) {
            if (value!.isEmpty) {
              return 'Last Name must not be empty';
            }
            return null;
          },
          label: 'Last Name',
          prefixIcon: Icons.person_outline,
          type: TextInputType.name,
        ),
        verticalSpace(12.h),

        Text('Email'),
        DefaultFormField(
          controller: cartCubit.emailController,
          action: TextInputAction.next,
          validate: (value) {
            if (value!.isEmpty) {
              return 'Email must not be empty';
            }
            return null;
          },
          label: 'Email',
          prefixIcon: (Icons.email),
          type: TextInputType.emailAddress,
        ),
        verticalSpace(12.h),

        Text('Phone'),
        DefaultFormField(
          controller: cartCubit.phoneController,
          action: TextInputAction.next,
          validate: (value) {
            if (value!.isEmpty) {
              return 'Phone must not be empty';
            }
            return null;
          },
          label: 'Phone',
          prefixIcon: (Icons.phone),
          type: TextInputType.phone,
        ),
        verticalSpace(12.h),

        Text('City'),
        DefaultFormField(
          controller: cartCubit.cityController,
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
          controller: cartCubit.countryController,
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
          controller: cartCubit.addressController,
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
