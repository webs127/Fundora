import 'package:fundora/feature/auth/domain/entities/user.dart';

class UserModel extends User {
  new({
    required super.id,
    required super.name,
    required super.email,
    super.phone,
    super.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'phone': phone,
    'createdAt': createdAt,
  };
}
