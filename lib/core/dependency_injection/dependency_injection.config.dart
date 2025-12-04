// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:ilare_task/core/router/app_router.dart' as _i928;
import 'package:ilare_task/features/outlier_finder/domain/outlier_finder_algorithm.dart'
    as _i161;
import 'package:ilare_task/features/outlier_finder/domain/outlier_finder_algorithm_impl.dart'
    as _i393;
import 'package:ilare_task/features/outlier_finder/services/outlier_service.dart'
    as _i315;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i928.AppRouter>(() => _i928.AppRouter());
    gh.factory<_i161.OutlierFinderAlgorithm>(
      () => _i393.OutlierFinderAlgorithmImpl(),
    );
    gh.lazySingleton<_i315.OutlierService>(
      () => _i315.OutlierService(gh<_i161.OutlierFinderAlgorithm>()),
    );
    return this;
  }
}
