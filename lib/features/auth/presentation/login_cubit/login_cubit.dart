import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:tot_task/core/graphql/graphql_client.dart';
import 'package:tot_task/core/helpers/cache_helper.dart';
import 'package:tot_task/core/networking/api_services.dart';
import 'package:tot_task/core/widgets/snak_bar.dart';
import 'package:tot_task/features/auth/data/datasources/graphql_mutations.dart';
import 'package:tot_task/features/auth/data/models/login_model.dart';
import 'package:tot_task/features/auth/data/repositories/login_repository_impl.dart';
import 'package:tot_task/features/auth/presentation/login_cubit/login_state.dart';

class LoginCubit extends Cubit<LoginStates> {
  final Dio dio;

  LoginCubit(this.dio) : super(LoginInitial());

  static LoginCubit get(context) => BlocProvider.of(context);
  final client = initializeClient();
  final secureStorage = FlutterSecureStorage();
  bool isPasswordVisible = true;
  var passwordController = TextEditingController();
  var nameController = TextEditingController();
  var emailController = TextEditingController();

  void changePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    emit(ChangePasswordVisibility());
  }

  Future<void> createNewUser(BuildContext context) async {
    if (passwordController.text.isEmpty ||
        nameController.text.isEmpty ||
        emailController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    try {
      final result = await client.value.mutate(
        MutationOptions(
          document: gql(createUserMutation),
          variables: {
            'email': emailController.text,
            'password': passwordController.text,
            'userName': nameController.text,
          },
        ),
      );

      final createUserData = result.data?['createUser'];

      if (createUserData['succeeded'] == true) {
        CacheHelper.putString(key: 'name', value: nameController.text);

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(snackBarWidget(text: 'User created successfully'));
        GoRouter.of(context).goNamed('home');
      } else {
        final errors = createUserData['errors'] as List<dynamic>?;
        if (errors != null && errors.isNotEmpty) {
          final errorMessages = errors
              .map((e) => e['description']?.toString() ?? 'Unknown error')
              .join('\n');

          ScaffoldMessenger.of(
            context,
          ).showSnackBar(snackBarWidget(text: errorMessages));
        } else {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(snackBarWidget(text: 'User creation failed'));
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(snackBarWidget(text: 'Exception: ${e.toString()}'));
    }
  }

  Future<void> loginUser(BuildContext context) async {
    if (passwordController.text.isEmpty || nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    try {
      final apiServices = ApiServices(dio);
      final myRepo = LoginRepoImpl(apiServices);

      final loginRequest = LoginRequest(
        grant_type: 'password',
        scope: 'offline_access',
        username: nameController.text,
        password: passwordController.text,
      );

      final result = await myRepo.login(loginRequest);

      result.when(
        success: (tokenModel) async {
          final token = tokenModel.accessToken;

          await secureStorage.write(key: 'access_token', value: token);
          CacheHelper.putString(key: 'name', value: nameController.text);

          ScaffoldMessenger.of(
            context,
          ).showSnackBar(snackBarWidget(text: 'User logged in successfully'));
          GoRouter.of(context).goNamed('home');
        },
        failure: (error) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Login failed: $error')));
        },
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(snackBarWidget(text: 'Exception: ${e.toString()}'));
    }
  }

  Future<void> logoutUser(BuildContext context) async {
    await secureStorage.delete(key: 'access_token');
    GoRouter.of(context).goNamed('welcomeScreen');
  }

}
