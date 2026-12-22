import 'package:fundora/feature/auth/domain/entities/auth_response.dart';
import 'package:fundora/feature/auth/domain/entities/login_request.dart';
import 'package:fundora/feature/auth/domain/repositries/auth_repositry.dart';

class Login {
  final AuthRepositry _repositry;

  new({required this._repositry});

  Future<AuthResponse> call(LoginRequest req) async {
    try {
      return await _repositry.login(req);
    } catch (e) {
      throw Exception("Error occured!!!");
    }
  }
}
