import 'package:get_it/get_it.dart';

import 'core/network/api_client.dart';
import 'features/auth/data/data_sources/auth_remote_datasource_impl.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/use_cases/login_user.dart';
import 'features/auth/presentation/bloc/login_cubit.dart';

final sl=GetIt.instance;

void init(){
  sl.registerLazySingleton(() => ApiClient());
  sl.registerLazySingleton(() => AuthRemoteDatasourceImpl(sl()));
  sl.registerLazySingleton(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton(() => LoginUser(sl()));
  sl.registerFactory(() => LoginCubit(sl()));

}