import 'package:fundora/feature/auth/domain/entities/register_request.dart';

class RegisterModel extends RegisterRequest {
  new({
    required super.name,
    required super.email,
    required super.password,
    super.phone,
  });

  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(
      name: json['name'],
      email: json['email'],
      password: json['password'],
      phone: json['phone'],
    );
  }
  Map<String, dynamic> toJson() => {
    'name': name,
    'email': email,
    'password': password,
    'phone': phone,
  };
}
