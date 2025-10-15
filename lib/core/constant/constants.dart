import 'package:tot_task/core/graphql/graphql_client.dart';

String? token;
final client = initializeClient();
int cartCount = 0;
final Map<dynamic, dynamic> userData = {};
final List<dynamic> addresses = [];
String? shippmentAddres;
