import 'package:auth_sqlite/domain/entities/users.dart';
import 'package:auth_sqlite/domain/repositories/users_repository.dart';

class RegisterUseCase {
  final UsersRepository repository;

  RegisterUseCase({required this.repository});

  Future<int> call(UsersEntity user) async {
    return await repository.register(user);
  }
}
