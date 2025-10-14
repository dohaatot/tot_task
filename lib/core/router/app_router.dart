import 'package:go_router/go_router.dart';
import 'package:tot_task/features/auth/presentation/screens/login_screen.dart';
import 'package:tot_task/features/auth/presentation/screens/register_screen.dart';
import 'package:tot_task/features/auth/presentation/screens/splash_screen.dart';
import 'package:tot_task/features/auth/presentation/screens/welcome_screen.dart';
import 'package:tot_task/features/cart/presentation/screens/payment.dart';
import 'package:tot_task/features/home/presentation/screens/profile_screen.dart';
import 'package:tot_task/features/order/presentation/screens/orders_screen.dart';
import '../../features/cart/presentation/screens/cart_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import 'route_names.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/welcomeScreen',
      name: RouteNames.welcomeScreen,
      builder: (context, state) => WelcomeScreen(),
    ),
    GoRoute(
      path: '/register',
      name: RouteNames.register,
      builder: (context, state) => RegisterScreen(),
    ),
    GoRoute(
      path: '/login',
      name: RouteNames.login,
      builder: (context, state) => LoginScreen(),
    ),
    GoRoute(
      path: '/',
      name: RouteNames.home,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/cart',
      name: RouteNames.cart,
      builder: (context, state) => const CartScreen(),
    ),

    GoRoute(
      path: '/orders',
      name: RouteNames.orders,
      builder: (context, state) => const OrdersScreen(),
    ),
    GoRoute(
      path: '/profile',
      name: RouteNames.profile,
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/payment',
      name: RouteNames.payment,
      builder: (context, state) => const OnlinePaymentScreen(sessionId: '',),
    ),
  ],
);
