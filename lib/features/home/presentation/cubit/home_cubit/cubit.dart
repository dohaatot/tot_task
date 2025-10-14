import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:tot_task/core/constant/constants.dart';
import 'package:tot_task/core/helpers/cache_helper.dart';
import 'package:tot_task/features/home/data/datasources/graphql_queries.dart';
import 'package:tot_task/features/home/presentation/cubit/home_cubit/states.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInitial());

  static HomeCubit get(context) => BlocProvider.of(context);

  final secureStorage = FlutterSecureStorage();
  List categories = [];
  String newCategoriesEndCursor = '';
  String newProductsEndCursor = '';

  List products = [];

  void init() async {
    emit(HomeLoading());
    await fetchCategories(null);
    await fetchProducts(null);
    await getToken();
    await fetchUserData();
    // emit(HomeLoaded());
  }

  Future<String?> getToken() async {
    token = await secureStorage.read(key: 'access_token');
    log(token.toString());
    return token;
  }

  // Future<void> getAllCategories() async {
  //   emit(HomeLoading());

  //   final result = await getCategories();

  //   result.when(
  //     success: (data) {
  //       categories = data;
  //       emit(HomeCategoriesLoaded(data));
  //     },
  //     failure: (error) {
  //       if (error is NoInternetConnection) {
  //         emit(NetworkError());
  //       } else {
  //         emit(HomeError(error.toString()));
  //       }
  //     },
  //   );
  // }

  // Future<void> getAllProducts() async {
  //   emit(HomeLoading());

  //   final result = await getProducts();

  //   result.when(
  //     success: (data) {
  //       products = data;
  //       emit(HomeProductsLoaded(data));
  //     },
  //     failure: (error) {
  //       if (error is NoInternetConnection) {
  //         emit(NetworkError());
  //       } else {
  //         emit(HomeError(error.toString()));
  //       }
  //     },
  //   );
  // }

  Future<void> fetchProducts(String? sort) async {
    emit(CategoriesLoading());
    try {
      final result = await client.value.query(
        QueryOptions(
          document: gql(getProductsQuery),
          variables: {'after': null, 'sort': sort},
        ),
      );

      if (result.hasException) {
        emit(HomeError(result.exception.toString()));
        return;
      }

      products = result.data?['products']?['items'] ?? [];
      newProductsEndCursor =
          result.data?['products']?['pageInfo']?['endCursor'];

      emit(HomeProductsLoaded(products));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> fetchMoreProducts() async {
    try {
      final result = await client.value.query(
        QueryOptions(
          document: gql(getProductsQuery),
          variables: {'after': newProductsEndCursor},
        ),
      );

      if (result.hasException) {
        emit(HomeError(result.exception.toString()));
        return;
      }

      products.addAll(result.data?['products']?['items']);
      newProductsEndCursor =
          result.data?['products']?['pageInfo']?['endCursor'];

      emit(HomeProductsLoaded(products));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> fetchCategories(String? sort) async {
    categories.clear();
    // emit(CategoriesLoading());

    try {
      final result = await client.value.query(
        QueryOptions(
          document: gql(getCategoriesQuery),
          variables: {'after': null, 'sort': sort},
        ),
      );

      if (result.hasException) {
        emit(HomeError(result.exception.toString()));
        return;
      }

      categories = result.data?['categories']?['items'] ?? [];
      newCategoriesEndCursor =
          result.data?['categories']?['pageInfo']?['endCursor'];

      emit(HomeCategoriesLoaded(categories));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> fetchMoreCategories() async {
    try {
      final result = await client.value.query(
        QueryOptions(
          document: gql(getCategoriesQuery),
          variables: {'after': newCategoriesEndCursor},
        ),
      );

      if (result.hasException) {
        emit(HomeError(result.exception.toString()));
        return;
      }

      categories.addAll(result.data?['categories']?['items']);
      newCategoriesEndCursor =
          result.data?['categories']?['pageInfo']?['endCursor'];

      emit(HomeCategoriesLoaded(categories));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  final userData = {};
  final addresses = [];
  Future<void> fetchUserData() async {
    emit(HomeLoading());
    try {
      final result = await client.value.query(
        QueryOptions(document: gql(getMe)),
      );

      if (result.hasException) {
        emit(HomeError(result.exception.toString()));
        return;
      }

      final userId = result.data?['me']?['id'];
      final memberId = result.data?['me']?['memberId'];

      userData.addAll(result.data?['me']);
      // addresses.addAll(result.data?['me']?['contact']?['addresses']);
      // print(addresses);

      if (userId != null) {
        await CacheHelper.putString(key: 'userId', value: userId);
      } else {
        emit(HomeError('User ID is null'));
      }
      if (memberId != null) {
        await CacheHelper.putString(key: 'memberId', value: memberId);
      } else {
        emit(HomeError('User ID is null'));
      }

      emit(HomeLoaded());
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
