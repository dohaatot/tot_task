import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:tot_task/core/constant/constants.dart';
import 'package:tot_task/core/helpers/cache_helper.dart';
import 'package:tot_task/features/order/data/datasourse/graphql_queries.dart';
import 'package:tot_task/features/order/presentation/cubit/order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  OrderCubit() : super(OrderInitial());

  static OrderCubit get(context) => BlocProvider.of(context);

  Future<void> fetchOrders() async {
    print('dddddddddddd');
    final userId = await CacheHelper.getData(key: 'userId');
    final result = await client.value.query(
      QueryOptions(
        document: gql(fetchOrdersQuery),
        variables: {'userId': userId},
      ),
    );

    print('aaaaaaaaaaa');
    log(result.data.toString());
    emit(OrderLoaded(result.data?['orders']?['items']));
  }
}
