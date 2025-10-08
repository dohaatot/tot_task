import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:tot_task/core/helpers/spacing_helper.dart';
import 'package:tot_task/core/widgets/default_button.dart';
import 'package:tot_task/features/home/presentation/widgets/app_name.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              verticalSpace(0.2.sh),

              ShimmerAppTitle(fontSize: 30.sp),
              verticalSpace(0.5.sh),

              SizedBox(
                height: 0.06.sh,
                width: 0.8.sw,
                child: DefaultButton(
                  title: 'Login',
                  onPressed: () {
                    GoRouter.of(context).goNamed('login');
                  },
                ),
              ),
              verticalSpace(0.03.sh),

              SizedBox(
                height: 0.06.sh,
                width: 0.8.sw,
                child: DefaultButton(
                  title: 'Register',
                  onPressed: () {
                    GoRouter.of(context).goNamed('register');
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
