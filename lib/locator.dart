import 'package:get_it/get_it.dart';
import 'package:testflutter/features/home/viewmodel/home_bloc.dart';
import 'package:testflutter/repositories/auth_repository.dart';
import 'package:testflutter/repositories/home_repository.dart';

import 'core/network/api_client.dart';
import 'core/network/api_end_points.dart';
import 'features/login/viewmodel/login_bloc.dart';

final locator = GetIt.instance;

Future<void> initDependencies() async {
  // Api Client
  locator.registerLazySingleton<ApiClient>(() => ApiClient(baseUrl: ApiEndpoints.baseUrl));

  // Repository
  locator.registerLazySingleton<AuthRepository>(() => AuthRepository( apiClient: locator()));

  // Bloc
  locator.registerFactory<LoginBloc>(() => LoginBloc(authRepository: locator()));


  locator.registerLazySingleton<HomeRepository>(() => HomeRepository(apiClient: locator()));
  locator.registerFactory<HomeBloc>(() => HomeBloc(homeRepository: locator()));
}
