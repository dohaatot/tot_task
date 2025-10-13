import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tot_task/core/di/service_locator.dart';
import 'package:tot_task/core/helpers/spacing_helper.dart';
import 'package:tot_task/core/theme/app_colors.dart';
import 'package:tot_task/features/auth/presentation/login_cubit/login_cubit.dart';
import 'package:tot_task/features/auth/presentation/login_cubit/login_state.dart';
import 'package:tot_task/features/home/presentation/widgets/app_name.dart';

class RegisterScreen extends StatelessWidget {
  final formKey = GlobalKey<FormState>();
  RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<LoginCubit>(),
      child: BlocConsumer<LoginCubit, LoginStates>(
        listener: (context, state) {},
        builder: (context, state) {
          LoginCubit loginCubit = LoginCubit.get(context);

          return Scaffold(
            body: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(2.w),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      verticalSpace(0.09.sh),
                      Center(child: ShimmerAppTitle(fontSize: 30.sp)),
                      verticalSpace(0.05.sh),

                      Padding(
                        padding: EdgeInsets.only(left: 0.05.sw),
                        child: Text(
                          'Register',
                          style: TextStyle(
                            fontSize: 25.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      verticalSpace(0.01.sh),

                      Padding(
                        padding: EdgeInsets.only(left: 0.05.sw),
                        child: Text(
                          'Welcome To ToT Platform',
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      verticalSpace(0.05.sh),

                      Center(
                        child: SizedBox(
                          height: 0.06.sh,
                          width: 0.8.sw,
                          child: TextFormField(
                            controller: loginCubit.firstNameController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Name must not be empty';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              labelText: 'First Name',
                              prefixIcon: Icon(Icons.person),
                              prefixIconColor: AppColors.primary,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                          ),
                        ),
                      ),
                      verticalSpace(0.03.sh),
                      Center(
                        child: SizedBox(
                          height: 0.06.sh,
                          width: 0.8.sw,
                          child: TextFormField(
                            controller: loginCubit.lastNameController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Name must not be empty';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              labelText: 'Last Name',
                              prefixIcon: Icon(Icons.person),
                              prefixIconColor: AppColors.primary,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                          ),
                        ),
                      ),
                      verticalSpace(0.03.sh),

                      Center(
                        child: SizedBox(
                          height: 0.06.sh,
                          width: 0.8.sw,
                          child: TextFormField(
                            controller: loginCubit.userNameController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Name must not be empty';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              labelText: 'User Name',
                              prefixIcon: Icon(Icons.person),
                              prefixIconColor: AppColors.primary,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                          ),
                        ),
                      ),
                      verticalSpace(0.03.sh),
                      Center(
                        child: SizedBox(
                          height: 0.06.sh,
                          width: 0.8.sw,
                          child: TextFormField(
                            controller: loginCubit.phoneNumberController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'phone number must not be empty';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              labelText: 'Phone Number',
                              prefixIcon: Icon(Icons.phone),
                              prefixIconColor: AppColors.primary,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                          ),
                        ),
                      ),
                      verticalSpace(0.03.sh),

                      Center(
                        child: SizedBox(
                          height: 0.06.sh,
                          width: 0.8.sw,
                          child: TextFormField(
                            controller: loginCubit.emailController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'email must not be empty';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              labelText: 'Email',
                              prefixIcon: Icon(Icons.email),
                              prefixIconColor: AppColors.primary,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                          ),
                        ),
                      ),
                      verticalSpace(0.03.sh),

                      Center(
                        child: SizedBox(
                          height: 0.06.sh,
                          width: 0.8.sw,
                          child: TextFormField(
                            controller: loginCubit.passwordController,
                            keyboardType: TextInputType.visiblePassword,
                            textInputAction: TextInputAction.done,
                            obscureText: loginCubit.isPasswordVisible,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Password must not be empty';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              labelText: 'Password',
                              prefixIcon: Icon(Icons.lock),
                              prefixIconColor: AppColors.primary,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  loginCubit.isPasswordVisible
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: AppColors.primary,
                                ),
                                onPressed: () {
                                  loginCubit.changePasswordVisibility();
                                },
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                          ),
                        ),
                      ),
                      verticalSpace(0.07.sh),

                      Center(
                        child: SizedBox(
                          height: 0.045.sh,
                          width: 0.5.sw,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                            onPressed: () async {
                              final isValid = formKey.currentState?.validate();
                              if (isValid ?? false) {
                                await loginCubit.createNewUser(context);
                              }
                            },
                            child: Text(
                              'Login',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16.sp,
                              ),
                            ),
                          ),
                        ),
                      ),
                      verticalSpace(0.05.sh),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
