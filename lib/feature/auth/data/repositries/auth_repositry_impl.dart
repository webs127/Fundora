import 'package:fundora/feature/auth/data/model/login_model.dart';
import 'package:fundora/feature/auth/data/model/register_model.dart';
import 'package:fundora/feature/auth/domain/entities/auth_response.dart';
import 'package:fundora/feature/auth/domain/entities/login_request.dart';
import 'package:fundora/feature/auth/domain/entities/register_request.dart';
import 'package:fundora/feature/auth/domain/entities/user.dart';
import 'package:fundora/feature/auth/domain/repositries/auth_repositry.dart';
import 'package:uuid/uuid.dart';

class AuthRepositryImpl extends AuthRepositry {
  @override
  Future<AuthResponse> login(LoginRequest request) {
    final loginRequest = LoginModel(
      email: request.email,
      password: request.password,
    );
    return Future.delayed(Duration(seconds: 2), () {
      return AuthResponse(
        user: User(id: Uuid().v1(), name: "DAvid", email: loginRequest.email),
        token: Uuid().v4(),
      );
    });
  }

  @override
  Future<AuthResponse> register(RegisterRequest request) {
    final registerRequest = RegisterModel(
      name: request.name,
      email: request.email,
      password: request.password,
    );
    return Future.delayed(Duration(seconds: 2), () {
      return AuthResponse(
        user: User(id: Uuid().v1(), name: registerRequest.name, email: registerRequest.email),
        token: Uuid().v4(),
      );
    });
  }
}
