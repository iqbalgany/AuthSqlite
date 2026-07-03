import 'package:auth_sqlite/domain/entities/users.dart';
import 'package:auth_sqlite/domain/repositories/users_repository.dart';

class LoginUseCase {
  final UsersRepository repository;

  LoginUseCase({required this.repository});

  Future<int> call(UsersEntity user) async {
    return await repository.login(user);
  }
}
