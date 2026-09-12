class UserModel {
  final int? id;
  final String? name;
  final String? email;
  final String? role;
  final bool? isActive;
  final bool? mustChangePassword;

  const UserModel({
    this.id,
    this.name,
    this.email,
    this.role,
    this.isActive,
    this.mustChangePassword,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      role: json['role'] as String?,
      isActive: json['is_active'] as bool?,
      mustChangePassword: json['must_change_password'] as bool?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'role': role,
        'is_active': isActive,
        'must_change_password': mustChangePassword,
      };
}
