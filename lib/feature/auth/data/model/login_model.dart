import 'package:fundora/feature/auth/domain/entities/login_request.dart';

class LoginModel extends LoginRequest {
  new({required super.email, required super.password});

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(email: json['email'], password: json['password']);
  }
  Map<String, dynamic> toJson() => {'email': email, 'password': password};
}
