import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BackArrow extends StatelessWidget {
  const BackArrow({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back_ios),
      onPressed: () async{
        final router = GoRouter.of(context);
        if (router.canPop()) {
          router.pop();
        } else {
          router.goNamed('home');
        }
      },
    );
  }
}
