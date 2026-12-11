import 'package:easy_store/features/auth/domain/user.dart';

abstract class AuthRepository {
  Future<User> login(String username, String password);
}
