/// Response DTO returned from auth endpoints.
class AuthResponseDto {
  final String userId;
  final String name;
  final String? token;

  const AuthResponseDto({required this.userId, required this.name, this.token});

  factory AuthResponseDto.fromJson(Map<String, dynamic> json) => AuthResponseDto(
        userId: json['userId'] as String? ?? '',
        name: json['name'] as String? ?? '',
        token: json['token'] as String?,
      );
}
