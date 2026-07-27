class UserModel {
  final String userId;
  final String name;
  final String? token; // JWT deferred — nullable for now
  
  const UserModel({required this.userId, required this.name, this.token});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId: json['userId'] as String? ?? '',
      name: json['name'] as String? ?? '',
      token: json['token'] as String?, // null until JWT phase
    );
  }

  bool get isAuthenticated => token != null && token!.isNotEmpty;
}
