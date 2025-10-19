import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tot_task/features/home/presentation/cubit/bottom_nav_cubit/cubit.dart';
import 'package:tot_task/features/home/presentation/cubit/bottom_nav_cubit/states.dart';
import 'package:tot_task/features/home/presentation/widgets/bottom_bar_widget.dart';

class HomeLayout extends StatelessWidget {
  final StatefulNavigationShell child;

  const HomeLayout({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
         bottomNavigationBar: BlocBuilder<BottomNavCubit, BottomNavState>(
        builder: (context, state) {
          return CustomBottomBar(
            selectedIndex: state.currentIndex,
            onTap: (index) => context.read<BottomNavCubit>().updateIndex(index),
          );
        },
      ),

      );
  }
}
