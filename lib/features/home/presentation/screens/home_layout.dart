import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tot_task/features/home/presentation/widgets/bottom_bar_widget.dart';

class HomeLayout extends StatelessWidget {
  final StatefulNavigationShell child;

  const HomeLayout({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: CustomBottomBar(
        selectedIndex: child.currentIndex,
        onTap: (index) => child.goBranch(index),
      ),
    );
  }
}
