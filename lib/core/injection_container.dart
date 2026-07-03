import 'package:auth_sqlite/core/database/database_helper.dart';
import 'package:auth_sqlite/data/datasources/local/users_local_datasource.dart';
import 'package:auth_sqlite/data/repositories/users_repository_impl.dart';
import 'package:auth_sqlite/domain/repositories/users_repository.dart';
import 'package:auth_sqlite/domain/usecases/login_use_case.dart';
import 'package:auth_sqlite/domain/usecases/logout_use_case.dart';
import 'package:auth_sqlite/domain/usecases/register_use_case.dart';
import 'package:auth_sqlite/presentation/cubits/users_cubit.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> initDependencies() async {
  // Database Helper
  getIt.registerLazySingleton(() => DatabaseHelper());

  // Datasource
  getIt.registerLazySingleton<UsersLocalDatasource>(
    () => UsersLocalDatasourceImpl(dbHelper: getIt()),
  );

  // Repository
  getIt.registerLazySingleton<UsersRepository>(
    () => UsersRepositoryImpl(usersLocalDatasource: getIt()),
  );

  // Usecase
  getIt.registerLazySingleton(() => LoginUseCase(repository: getIt()));

  getIt.registerLazySingleton(() => RegisterUseCase(repository: getIt()));

  getIt.registerLazySingleton(() => LogoutUseCase(repository: getIt()));

  // Cubit
  getIt.registerFactory(
    () => UsersCubit(
      loginUseCase: getIt(),
      registerUseCase: getIt(),
      logoutUseCase: getIt(),
    ),
  );
}
