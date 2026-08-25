class User {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;
  final String role; // e.g. 'client', 'barber', 'admin'

  User({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    this.role = 'client',
  });

  User copyWith({String? name, String? avatarUrl, String? role}) {
    return User(
      id: id,
      name: name ?? this.name,
      email: email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      role: role ?? this.role,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'avatarUrl': avatarUrl,
        'role': role,
      };

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      avatarUrl: json['avatarUrl'] as String?,
      role: json['role'] as String? ?? 'client',
    );
  }
}
