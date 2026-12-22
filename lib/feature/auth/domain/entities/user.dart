class User {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final DateTime? createdAt;

  new({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.createdAt,
  });
}
