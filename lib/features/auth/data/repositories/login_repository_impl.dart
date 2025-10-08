import 'package:tot_task/core/networking/api_result.dart';
import 'package:tot_task/core/networking/api_services.dart';
import 'package:tot_task/core/networking/network_exceptions.dart';
import 'package:tot_task/features/auth/data/models/login_model.dart';
import 'package:tot_task/features/auth/data/models/token_model.dart';
import 'package:tot_task/features/auth/domain/repositories/login.dart';

class LoginRepoImpl implements LoginRepository {
  final ApiServices apiServices;

  LoginRepoImpl(this.apiServices);

  @override
  Future<ApiResult<TokenModel>> login(LoginRequest body) async {
    try {
      final response = await apiServices.login(
        body.grant_type,
        body.scope,
        body.username,
        body.password,
      );
      return Success(response);
    } catch (error) {
      return Failure(NetworkExceptions.getDioException(error));
    }
  }
}
