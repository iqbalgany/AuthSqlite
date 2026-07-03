import 'package:auth_sqlite/core/database/database_helper.dart';
import 'package:auth_sqlite/core/utils/password_helper.dart';
import 'package:auth_sqlite/data/models/users.dart';

abstract class UsersLocalDatasource {
  Future<int> login(UsersModel user);
  Future<int> register(UsersModel user);
  Future<int> logout();
}

class UsersLocalDatasourceImpl implements UsersLocalDatasource {
  final DatabaseHelper dbHelper;

  UsersLocalDatasourceImpl({required this.dbHelper});

  @override
  Future<int> login(UsersModel user) async {
    final db = await dbHelper.database;

    final hashedPassword = PasswordHelper.hashPassword(user.password);

    final List<Map<String, dynamic>> results = await db.query(
      'users',
      where: 'user_name = ? AND password = ?',
      whereArgs: [user.userName, hashedPassword],
    );

    if (results.isNotEmpty) {
      return results.first['user_id'] as int;
    } else {
      return 0;
    }
  }

  @override
  Future<int> logout() async {
    return 1;
  }

  @override
  Future<int> register(UsersModel user) async {
    final db = await dbHelper.database;

    Map<String, dynamic> userData = user.toJson();
    userData.remove('user_id');

    userData['password'] = PasswordHelper.hashPassword(user.password);

    final id = await db.insert('users', userData);
    return id;
  }
}
