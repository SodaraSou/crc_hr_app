class User {
  final int id;
  final String name;
  final String email;
  final DateTime memberSince;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.memberSince,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      memberSince: DateTime.parse(json['member_since'] as String),
    );
  }
}
