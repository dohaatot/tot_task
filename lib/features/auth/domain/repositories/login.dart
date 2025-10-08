import 'package:tot_task/features/auth/data/models/login_model.dart';
import 'package:tot_task/features/auth/data/models/token_model.dart';
import '../../../../core/networking/api_result.dart';

abstract class LoginRepository {
  Future<ApiResult<TokenModel>> login(LoginRequest body);

}