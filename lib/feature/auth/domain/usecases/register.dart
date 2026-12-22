import 'package:fundora/feature/auth/domain/entities/auth_response.dart';
import 'package:fundora/feature/auth/domain/entities/register_request.dart';
import 'package:fundora/feature/auth/domain/repositries/auth_repositry.dart';

class Register {
  final AuthRepositry _repositry;

  new({required this._repositry});

  Future<AuthResponse> call(RegisterRequest req) async {
    try {
      return await _repositry.register(req);
    } catch (e) {
      throw Exception("Error occured!!!");
    }
  }
}
