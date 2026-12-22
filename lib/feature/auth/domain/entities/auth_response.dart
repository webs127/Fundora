import 'package:fundora/feature/auth/domain/entities/user.dart';

class AuthResponse {
  final User user;
  final String token;
  final String? refreshToekn;

  new({required this.user, required this.token, this.refreshToekn});
}
