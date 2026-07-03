import 'package:auth_sqlite/domain/repositories/users_repository.dart';

class LogoutUseCase {
  final UsersRepository repository;

  LogoutUseCase({required this.repository});

  Future<int> call() async {
    return await repository.logout();
  }
}
