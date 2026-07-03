part of 'users_cubit.dart';

sealed class UsersState extends Equatable {
  const UsersState();

  @override
  List<Object?> get props => [];
}

final class UsersInitial extends UsersState {}

final class UsersLoading extends UsersState {}

final class UsersSuccess extends UsersState {
  final String? message;

  const UsersSuccess({this.message});

  @override
  List<Object?> get props => [message];
}

final class UsersAuthenticated extends UsersState {
  final int userId;

  const UsersAuthenticated({required this.userId});

  @override
  List<Object?> get props => [userId];
}

final class UsersUnauthenticated extends UsersState {}

final class UsersFailed extends UsersState {
  final String? message;

  const UsersFailed({this.message});

  @override
  List<Object?> get props => [message];
}
