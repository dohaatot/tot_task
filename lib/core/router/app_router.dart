import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tot_task/core/helpers/cache_helper.dart';
import 'package:tot_task/features/auth/presentation/screens/login_screen.dart';
import 'package:tot_task/features/auth/presentation/screens/register_screen.dart';
import 'package:tot_task/features/auth/presentation/screens/welcome_screen.dart';
import 'package:tot_task/features/cart/presentation/cart_cubit/cubit.dart';
import 'package:tot_task/features/cart/presentation/screens/payment.dart';
import 'package:tot_task/features/home/presentation/screens/home_layout.dart';
import 'package:tot_task/features/home/presentation/screens/profile_screen.dart';
import 'package:tot_task/features/order/presentation/screens/orders_screen.dart';

import '../../features/cart/presentation/screens/cart_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import 'route_names.dart';

final navigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  final GoRouter appRouter = GoRouter(
    navigatorKey: navigatorKey,
    debugLogDiagnostics: true,
    initialLocation: '/welcomeScreen',
    routes: [
      _route(
        '/welcomeScreen',
        WelcomeScreen(),
        RouteNames.welcomeScreen,
        redirect: (context, state) async {
          final name = await CacheHelper.getData(key: 'name');
          if (name != null && name.isNotEmpty) {
            return '/';
          }
          return null;
        },
      ),
      _route('/register', RegisterScreen(), RouteNames.register),
      _route('/login', LoginScreen(), RouteNames.login),
      ShellRoute(
        builder: (context, state, child) {
          return MultiBlocProvider(
            providers: [BlocProvider(create: (_) => CartCubit()..init())],
            child: child,
          );
        },
        routes: [
          StatefulShellRoute.indexedStack(
            builder: (context, state, child) => HomeLayout(child: child),
            branches: [
              StatefulShellBranch(
                routes: [_route('/', const HomeScreen(), RouteNames.home)],
              ),
              StatefulShellBranch(
                routes: [
                  _route('/orders', const OrdersScreen(), RouteNames.orders),
                ],
              ),
              StatefulShellBranch(
                routes: [_route('/cart', const CartScreen(), RouteNames.cart)],
              ),
              StatefulShellBranch(
                routes: [
                  _route(
                    '/favorites',
                    const ProfileScreen(),
                    RouteNames.favorites,
                  ),
                ],
              ),
              StatefulShellBranch(
                routes: [
                  _route('/profile', const ProfileScreen(), RouteNames.profile),
                ],
              ),
            ],
          ),
        ],
      ),
      _route(
        '/payment',
        const OnlinePaymentScreen(sessionId: ''),
        RouteNames.payment,
      ),
    ],
  );

  static GoRoute _route(
    String path,
    Widget screen,
    String? name, {
    FutureOr<String?> Function(BuildContext, GoRouterState)? redirect,
  }) {
    return GoRoute(
      path: path,
      name: name,
      builder: (context, state) => screen,
      redirect: redirect,
    );
  }
}
