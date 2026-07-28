/// Request payload for register API calls.
class RegisterRequestDto {
  final String email;
  final String password;

  const RegisterRequestDto({required this.email, required this.password});

  Map<String, dynamic> toJson() => {'email': email, 'password': password};

  factory RegisterRequestDto.fromJson(Map<String, dynamic> json) =>
      RegisterRequestDto(
        email: json['email'] as String,
        password: json['password'] as String,
      );
}
