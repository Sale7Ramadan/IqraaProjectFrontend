import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:iqra_equestrian_schools/core/network/auth_interceptor.dart';
import 'package:iqra_equestrian_schools/core/network/dio_client.dart';
import 'package:iqra_equestrian_schools/core/storage/token_storage.dart';
import 'package:iqra_equestrian_schools/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:iqra_equestrian_schools/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:iqra_equestrian_schools/features/auth/domain/repositories/auth_repository.dart';
import 'package:iqra_equestrian_schools/features/auth/domain/usecases/login_usecase.dart';
import 'package:iqra_equestrian_schools/features/auth/domain/usecases/logout_usecase.dart';
import 'package:iqra_equestrian_schools/features/auth/domain/usecases/register_usecase.dart';
import 'package:iqra_equestrian_schools/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/data/datasources/beneficiary_remote_data_source.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/data/repositories/beneficiary_repository_impl.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/domain/repositories/beneficiary_repository.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/domain/usecases/get_centers_usecase.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/domain/usecases/get_horses_by_center_usecase.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/domain/usecases/request_to_join_usecase.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/presentation/cubit/beneficiary_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  getIt
    ..registerLazySingleton<TokenStorage>(() => TokenStorage())
    ..registerLazySingleton<AuthInterceptor>(
      () => AuthInterceptor(
        tokenStorage: getIt<TokenStorage>(),
        refreshDio: Dio(),
        onSessionExpired: () async {
          if (getIt.isRegistered<AuthCubit>()) {
            await getIt<AuthCubit>().forceLogout();
          }
        },
      ),
    )
    ..registerLazySingleton<DioClient>(
      () => DioClient(authInterceptor: getIt<AuthInterceptor>()),
    )
    ..registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(getIt<DioClient>()),
    )
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(
        remoteDataSource: getIt<AuthRemoteDataSource>(),
        tokenStorage: getIt<TokenStorage>(),
      ),
    )
    ..registerLazySingleton<LoginUseCase>(
      () => LoginUseCase(getIt<AuthRepository>()),
    )
    ..registerLazySingleton<RegisterUseCase>(
      () => RegisterUseCase(getIt<AuthRepository>()),
    )
    ..registerLazySingleton<LogoutUseCase>(
      () => LogoutUseCase(getIt<AuthRepository>()),
    )
    ..registerLazySingleton<AuthCubit>(
      () => AuthCubit(
        loginUseCase: getIt<LoginUseCase>(),
        registerUseCase: getIt<RegisterUseCase>(),
        logoutUseCase: getIt<LogoutUseCase>(),
        authRepository: getIt<AuthRepository>(),
      ),
    )
    ..registerLazySingleton<BeneficiaryRemoteDataSource>(
      () => BeneficiaryRemoteDataSourceImpl(getIt<DioClient>()),
    )
    ..registerLazySingleton<BeneficiaryRepository>(
      () => BeneficiaryRepositoryImpl(getIt<BeneficiaryRemoteDataSource>()),
    )
    ..registerLazySingleton<GetCentersUseCase>(
      () => GetCentersUseCase(getIt<BeneficiaryRepository>()),
    )
    ..registerLazySingleton<GetHorsesByCenterUseCase>(
      () => GetHorsesByCenterUseCase(getIt<BeneficiaryRepository>()),
    )
    ..registerLazySingleton<RequestToJoinUseCase>(
      () => RequestToJoinUseCase(getIt<BeneficiaryRepository>()),
    )
    ..registerFactory<BeneficiaryCubit>(
      () => BeneficiaryCubit(
        getCentersUseCase: getIt<GetCentersUseCase>(),
        getHorsesByCenterUseCase: getIt<GetHorsesByCenterUseCase>(),
        requestToJoinUseCase: getIt<RequestToJoinUseCase>(),
      ),
    );
}
