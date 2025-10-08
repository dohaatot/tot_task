import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:tot_task/core/graphql/graphql_client.dart';
import 'package:tot_task/core/helpers/cache_helper.dart';
import 'core/di/service_locator.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_cubit/cubit.dart';
import 'core/theme/theme_cubit/states.dart';
import 'features/cart/domain/usecases/cart_usecases.dart';
import 'features/cart/presentation/cart_cubit/cubit.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  await CacheHelper.init();
  final themeCubit = ThemeCubit();
  await themeCubit.loadTheme();


  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => themeCubit),
        BlocProvider(
          create: (_) => CartCubit(
            sl<GetAllCartItems>(),
            sl<AddCartItem>(),
            sl<UpdateCartItem>(),
            sl<DeleteCartItem>(),
            sl<ClearCart>(),
          )..loadCart(),
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        builder: (context, child) =>  MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
   MyApp({super.key});

  final client = initializeClient();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        final cubit = ThemeCubit.get(context);
        return GraphQLProvider(
          client:client ,
          child: MaterialApp.router(
            debugShowCheckedModeBanner: false,
            routerConfig: appRouter,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: cubit.currentMode,
            themeAnimationCurve: Curves.fastOutSlowIn,
            themeAnimationDuration: const Duration(milliseconds: 1000),
          ),
        );
      },
    );
  }
}
