import 'package:auth_sqlite/data/datasources/local/users_local_datasource.dart';
import 'package:auth_sqlite/data/models/users.dart';
import 'package:auth_sqlite/domain/entities/users.dart';
import 'package:auth_sqlite/domain/repositories/users_repository.dart';

class UsersRepositoryImpl implements UsersRepository {
  final UsersLocalDatasource usersLocalDatasource;

  UsersRepositoryImpl({required this.usersLocalDatasource});

  @override
  Future<int> login(UsersEntity user) async {
    final userModel = UsersModel.fromEntity(user);
    return await usersLocalDatasource.login(userModel);
  }

  @override
  Future<int> logout() async {
    return await usersLocalDatasource.logout();
  }

  @override
  Future<int> register(UsersEntity user) async {
    final userModel = UsersModel.fromEntity(user);
    return await usersLocalDatasource.register(userModel);
  }
}
