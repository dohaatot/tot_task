import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:tot_task/core/constant/constants.dart';

ValueNotifier<GraphQLClient> initializeClient() {
  final HttpLink httpLink = HttpLink('https://dev.alkhbaz.totplatform.net/graphql');

  final AuthLink authLink = AuthLink(
    getToken: () async => 'Bearer $token',
  );

  final Link link = authLink.concat(httpLink);

  return ValueNotifier(
    GraphQLClient(
      link: link,
      cache: GraphQLCache(store: InMemoryStore()),
    ),
  );
}
