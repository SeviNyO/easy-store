import 'dart:convert';
import 'dart:io';

import 'package:easy_store/features/auth/infrastructure/remote/login_request_dto.dart';
import 'package:easy_store/features/auth/infrastructure/remote/login_response_dto.dart';
import 'package:http/http.dart' as http;

class AuthApi {
  final String url = 'https://dummyjson.com/auth/login';

  Future<LoginResponseDto> login(String username, String password) async {
    final Uri uri = Uri.parse(url);
    final http.Response response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(
        LoginRequestDto(username: username, password: password).toJson(),
      ),
    );

    if (response.statusCode == HttpStatus.ok) {
      final Map<String, dynamic> json = jsonDecode(response.body);
      return LoginResponseDto.fromJson(json);
    }

    String message = 'Failed authentication';

    try {
      final Map<String, dynamic> json = jsonDecode(response.body);
      message = json['message'] ?? message;
    } catch (_) {
      message = 'Failed authentication';
    }

    throw Exception(message);
  }
}
