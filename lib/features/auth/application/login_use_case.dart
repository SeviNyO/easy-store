import 'package:easy_store/features/auth/domain/auth_repository.dart';
import 'package:easy_store/features/auth/domain/user.dart';

class LoginUseCase {
  final AuthRepository repository;

  const new({required this.repository});

  Future<User> execute(String username, String password) {
    return repository.login(username, password);
  }
}
