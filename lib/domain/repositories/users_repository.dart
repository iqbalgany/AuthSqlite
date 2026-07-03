import 'package:auth_sqlite/domain/entities/users.dart';

abstract class UsersRepository {
  Future<int> login(UsersEntity user);
  Future<int> register(UsersEntity user);
  Future<int> logout();
}
