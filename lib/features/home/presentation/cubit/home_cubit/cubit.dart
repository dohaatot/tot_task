import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:tot_task/core/constant/constants.dart';
import 'package:tot_task/core/helpers/cache_helper.dart';
import 'package:tot_task/features/home/data/datasources/graphql_mutation.dart';
import 'package:tot_task/features/home/data/datasources/graphql_queries.dart';
import 'package:tot_task/features/home/presentation/cubit/home_cubit/states.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInitial());

  static HomeCubit get(context) => BlocProvider.of(context);

  final secureStorage = FlutterSecureStorage();

  List categories = [];
  List products = [];
  String newCategoriesEndCursor = '';
  String newProductsEndCursor = '';

  final TextEditingController cityController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  void init() async {
    emit(HomeLoading());
    await fetchCategories(null);
    await fetchProducts(null);
    await fetchUserData();
  }

  Future<String?> getToken() async {
    token = await secureStorage.read(key: 'access_token');
    log(token.toString());
    return token;
  }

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

  Future<void> fetchUserData() async {
    addresses.clear();
    userData.clear();

    if (token == null) await getToken();
    try {
      final result = await client.value.query(
        QueryOptions(document: gql(getMe)),
      );
      log(result.data.toString());

      if (result.hasException) {
        emit(ProfileError(result.exception.toString()));
        return;
      }

      final userId = result.data?['me']?['id'];
      final memberId = result.data?['me']?['memberId'];
      final firstName = result.data?['me']?['contact']?['firstName'];
      final lastName = result.data?['me']?['contact']?['lastName'];
      final email = result.data?['me']?['contact']?['emails'][0];
      final phone = result.data?['me']?['contact']?['phones'][0];


      await CacheHelper.putString(key: 'userId', value: userId);
      await CacheHelper.putString(key: 'memberId', value: memberId);
      await CacheHelper.putString(key: 'firstName', value: firstName);
      await CacheHelper.putString(key: 'lastName', value: lastName);
      await CacheHelper.putString(key: 'email', value: email);
      await CacheHelper.putString(key: 'phone', value: phone);

      userData.addAll(result.data?['me']);
      addresses.addAll(result.data?['me']?['contact']?['addresses']?['items']);
      final defaultAddress = await CacheHelper.getData(key: 'defaultAddress');

      if (defaultAddress == null && addresses.isNotEmpty) {
        await CacheHelper.putString(
          key: 'defaultAddress',
          value: addresses[0]['line1'],
        );
        await CacheHelper.putString(
          key: 'defaultCity',
          value: addresses[0]['city'],
        );
        await CacheHelper.putString(
          key: 'defaultCountry',
          value: addresses[0]['countryName'],
        );
      } else {
        await setDefaultAddress(
          addresses.indexWhere((element) => element['line1'] == defaultAddress),
        );
      }

      if (userId != null) {
        await CacheHelper.putString(key: 'userId', value: userId);
      } else {
        emit(ProfileError('User ID is null'));
      }

      if (memberId != null) {
        await CacheHelper.putString(key: 'memberId', value: memberId);
      } else {
        emit(ProfileError('Member ID is null'));
      }

      emit(ProfileLoaded(addresses, userData));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }

  Future<void> setDefaultAddress(int index) async {
    final selected = addresses.removeAt(index);
    addresses.insert(0, selected);
    await CacheHelper.putString(
      key: 'defaultAddress',
      value: addresses[0]['line1'],
    );
    await CacheHelper.putString(
      key: 'defaultCity',
      value: addresses[0]['city'],
    );
    await CacheHelper.putString(
      key: 'defaultCountry',
      value: addresses[0]['countryName'],
    );
    emit(ProfileLoaded(List.from(addresses), userData));
  }

  Future<void> addAddress() async {
    emit(ProfileLoading());
    final memberId = await CacheHelper.getData(key: 'memberId');

    try {
      final result = await client.value.mutate(
        MutationOptions(
          document: gql(updateMemberAddresses),
          variables: {
            'memberId': memberId,
            'city': cityController.text,
            'countryName': countryController.text,
            'line1': addressController.text,
          },
        ),
      );

      if (result.hasException) {
        emit(ProfileError(result.exception.toString()));
        return;
      }

      if (result.data?['updateMemberAddresses']['status'] == 'Approved') {
        cityController.clear();
        countryController.clear();
        addressController.clear();

        addresses.clear();
        addresses.addAll(
          result.data?['updateMemberAddresses']['addresses']['items'],
        );
        emit(ProfileLoaded(List.from(addresses), userData));
      } else {
        emit(ProfileError('Failed to add address: ${result.data}'));
      }
    } catch (e) {
      emit(ProfileError('Error adding address: ${e.toString()}'));
    }
  }

  @override
  Future<void> close() {
    cityController.dispose();
    countryController.dispose();
    addressController.dispose();
    return super.close();
  }
}
