import 'package:auth_sqlite/domain/usecases/login_use_case.dart';
import 'package:auth_sqlite/domain/usecases/logout_use_case.dart';
import 'package:auth_sqlite/domain/usecases/register_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../domain/entities/users.dart';

part 'users_state.dart';

class UsersCubit extends Cubit<UsersState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final LogoutUseCase logoutUseCase;
  UsersCubit({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.logoutUseCase,
  }) : super(UsersInitial());

  Future<void> login(UsersEntity user) async {
    emit(UsersLoading());
    try {
      final userId = await loginUseCase(user);

      if (userId > 0) {
        emit(UsersAuthenticated(userId: userId));
      } else {
        emit(UsersFailed(message: 'Incorrect username or password!'));
      }
    } catch (e) {
      emit(UsersFailed(message: 'Login failed: ${e.toString()}'));
    }
  }

  Future<void> logout() async {
    emit(UsersLoading());
    try {
      await logoutUseCase();
      emit(UsersUnauthenticated());
    } catch (e) {
      emit(UsersFailed(message: 'Logout failed: ${e.toString()}'));
    }
  }

  Future<void> register(UsersEntity user) async {
    emit(UsersLoading());
    try {
      await registerUseCase(user);
      emit(
        UsersSuccess(message: 'Registration was successful! Please log in.'),
      );
    } catch (e) {
      emit(UsersFailed(message: 'Failed to register: ${e.toString()}'));
    }
  }
}
