import 'package:fundora/feature/auth/domain/entities/auth_response.dart';
import 'package:fundora/feature/auth/domain/entities/login_request.dart';
import 'package:fundora/feature/auth/domain/entities/register_request.dart';

abstract class AuthRepositry {
  Future<AuthResponse> login(LoginRequest request);
  Future<AuthResponse> register(RegisterRequest request);
}