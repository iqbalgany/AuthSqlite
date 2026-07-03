import 'package:auth_sqlite/domain/entities/users.dart';
import 'package:json_annotation/json_annotation.dart';

part 'users.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class UsersModel extends UsersEntity {
  const UsersModel({
    super.userId,
    required super.userName,
    required super.password,
  });

  factory UsersModel.fromJson(Map<String, dynamic> json) =>
      _$UsersModelFromJson(json);

  Map<String, dynamic> toJson() => _$UsersModelToJson(this);

  UsersEntity toEntity() {
    return UsersEntity(userName: userName, password: password);
  }

  factory UsersModel.fromEntity(UsersEntity entity) {
    return UsersModel(
      userName: entity.userName,
      password: entity.password,
      userId: entity.userId,
    );
  }
}
