import 'package:equatable/equatable.dart';

class UsersEntity extends Equatable {
  final int? userId;
  final String userName;
  final String password;

  const UsersEntity({
    this.userId,
    required this.userName,
    required this.password,
  });

  @override
  List<Object?> get props => [userId, userName, password];
}
