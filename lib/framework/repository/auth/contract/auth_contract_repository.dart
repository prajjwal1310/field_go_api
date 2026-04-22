import 'package:field_go_api/framework/repository/auth/models/auth_model.dart';

abstract class AuthContractRepository {
  Future<AuthModel?> login(String email, String userType, String password);
}