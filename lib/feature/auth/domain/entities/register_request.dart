class RegisterRequest {
  final String name;
  final String email;
  final String password;
  final String? phone;

  new({required this.name, required this.email, required this.password, this.phone});
}