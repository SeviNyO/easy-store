import 'package:easy_store/features/auth/application/login_use_case.dart';
import 'package:easy_store/features/auth/domain/user.dart';
import 'package:flutter/material.dart';

class LoginViewModel extends ChangeNotifier {
  final LoginUseCase login;

  User? user;
  bool isLoading = false;
  String? errorMessage;

  new({required this.login});

  Future<void> signIn(String username, String password) async {
    isLoading = true;
    user = null;
    errorMessage = null;
    notifyListeners();

    try {
      user = await login.execute(username, password);
    } catch (e) {
      errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
