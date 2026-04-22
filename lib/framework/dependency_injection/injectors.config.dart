// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:field_go_api/framework/controller/auth/auth_controller.dart'
    as _i42;
import 'package:field_go_api/framework/dependency_injection/modules/dio_setup.dart'
    as _i220;
import 'package:field_go_api/framework/provider/network/dio/dio_client.dart'
    as _i467;
import 'package:field_go_api/framework/repository/auth/contract/auth_contract_repository.dart'
    as _i525;
import 'package:field_go_api/framework/repository/auth/repository/auth_implementation_repository.dart'
    as _i188;
import 'package:field_go_api/framework/repository/dasboard/contract/dashboard_contract_repository.dart'
    as _i250;
import 'package:field_go_api/framework/repository/dasboard/repository/dashboard_implementation_repository.dart'
    as _i998;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioSetup = _$DioSetup();
    gh.lazySingleton<_i467.DioClient>(() => dioSetup.getDioClientInstance());
    gh.lazySingleton<_i250.DashboardContractRepository>(
      () => _i998.DashboardImplementationRepository(gh<_i467.DioClient>()),
    );
    gh.lazySingleton<_i525.AuthContractRepository>(
      () => _i188.AuthImplementationRepository(gh<_i467.DioClient>()),
    );
    gh.factory<_i42.AuthController>(
      () => _i42.AuthController(
        gh<_i525.AuthContractRepository>(),
        gh<_i250.DashboardContractRepository>(),
      ),
    );
    return this;
  }
}

class _$DioSetup extends _i220.DioSetup {}
