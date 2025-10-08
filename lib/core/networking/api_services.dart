import 'package:dio/dio.dart';
import 'package:retrofit/http.dart';
import 'package:retrofit/error_logger.dart';
import 'package:tot_task/core/networking/api_constants.dart';
import 'package:tot_task/features/auth/data/models/token_model.dart';
part 'api_services.g.dart';

@RestApi()
abstract class ApiServices {
  factory ApiServices(Dio dio, {String baseUrl}) = _ApiServices;

 @FormUrlEncoded()
@POST(ApiConstants.loginEndpoint)
Future<TokenModel> login(
  @Field("grant_type") String grantType,
  @Field("scope") String scope,
  @Field("username") String username,
  @Field("password") String password,
);

  

}