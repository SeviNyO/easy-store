import 'package:easy_store/features/auth/domain/auth_repository.dart';
import 'package:easy_store/features/auth/domain/user.dart';
import 'package:easy_store/features/auth/infrastructure/remote/auth_api.dart';
import 'package:easy_store/features/auth/infrastructure/remote/login_response_dto.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthApi api;

  const new({required this.api});

  @override
  Future<User> login(String username, String password) async {
    final LoginResponseDto dto = await api.login(username, password);

    return User(
      id: dto.id,
      username: dto.username,
      email: dto.email,
      firstName: dto.firstName,
      lastName: dto.lastName,
      image: dto.image,
    );
  }
}
