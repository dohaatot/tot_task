import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tot_task/core/helpers/cache_helper.dart';
import 'package:tot_task/core/theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
      WidgetsBinding.instance.addPostFrameCallback((_) {
    _checkLoginStatus();
      });
  }

  Future<void> _checkLoginStatus() async {
    final name = await CacheHelper.getData( key: 'name');

    if (!mounted) return;

    if (name != null && name.isNotEmpty) {
      GoRouter.of(context).goNamed('home');
    } else {
      GoRouter.of(context).goNamed('welcomeScreen');
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator(color: AppColors.primary,)));
  }
}
