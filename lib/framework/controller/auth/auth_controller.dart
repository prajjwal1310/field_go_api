import 'package:field_go_api/framework/dependency_injection/injectors.dart';
import 'package:field_go_api/framework/repository/auth/contract/auth_contract_repository.dart';
import 'package:field_go_api/framework/repository/auth/models/auth_model.dart';
import 'package:field_go_api/framework/repository/dasboard/contract/dashboard_contract_repository.dart';
import 'package:field_go_api/framework/repository/dasboard/models/dashboard_trip_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:field_go_api/framework/utils/shared_preference_helper.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:injectable/injectable.dart';

final authController = ChangeNotifierProvider<AuthController>((ref) => getIt<AuthController>());

@injectable
class AuthController extends ChangeNotifier {
  final AuthContractRepository authContractObj;
  final DashboardContractRepository dashboardContractObj;

  AuthController(this.authContractObj, this.dashboardContractObj);

  TextEditingController controllerEmail = TextEditingController();
  TextEditingController controllerPassword = TextEditingController();
  bool hidePassword = true;
  bool isEmailPassValidated = false;
  final formKey = GlobalKey<FormState>();
  DashboardModel? dashboardResp;

  Future<bool> loginApi() async {
    AuthModel? response = await authContractObj.login(controllerEmail.text, "USER", controllerPassword.text);
    if(response!=null){
      if(response.status == 200){
        DashboardModel? dashboardResponse = await dashboardContractObj.getDashboardData(response.data?.accessToken ?? "");
        if(dashboardResponse!=null){
          dashboardResp = dashboardResponse;
          return true;
        }
      }
    }
    return false;
  }

  void showPassword() {
    hidePassword = !hidePassword;
    notifyListeners();
  }

  void clearFields() {
    controllerPassword.clear();
    controllerEmail.clear();
    notifyListeners();
  }

  void validateForm() {
    if (formKey.currentState!.validate()) {
      isEmailPassValidated = true;
    } else {
      isEmailPassValidated = false;
    }
    notifyListeners();
  }

  String? validateEmail(String? value) {
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (value == null || value.isEmpty || !regex.hasMatch(value)) {
      return AppConstants.strEmailRequired;
    }
    return null;
  }

  String? passwordValidator(String? value, {bool? isLastForm}) {
    if (value == null || value.isEmpty) {
      return AppConstants.strPasswordRequired;
    }

    final hasUppercase = RegExp(r'[A-Z]').hasMatch(value);
    final hasLowercase = RegExp(r'[a-z]').hasMatch(value);
    final hasDigit = RegExp(r'[0-9]').hasMatch(value);
    final hasSpecialChar = RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value);

    if (value.length < 8 || value.length > 16) {
      return AppConstants.strPasswordLengthValidationMessage;
    }
    if (!hasUppercase) {
      return AppConstants.strContainUppercase;
    }
    if (!hasLowercase) {
      return AppConstants.strContainLowercase;
    }
    if (!hasDigit) {
      return AppConstants.strContainDigit;
    }
    if (!hasSpecialChar) {
      return AppConstants.strContainSpecialCharacter;
    }
    return null;
  }

  void loginUser() {
    SharedPreferenceHelper.sharedPreferences?.setBool('isUserLoggedIn', true);
    notifyListeners();
  }

  void logoutUser() {
    SharedPreferenceHelper.sharedPreferences?.setBool('isUserLoggedIn', false);
  }

  bool get isUserLoggedIn {
    return SharedPreferenceHelper.sharedPreferences?.getBool('isUserLoggedIn') ?? false;
  }
}