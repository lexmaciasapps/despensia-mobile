/// Domain entity representing an authenticated user.
///
/// NOTE: Token is intentionally NOT stored here — it's a transport concern, not
/// a business concept. The auth_state_provider handles token storage when JWT
/// phase arrives.
class UserEntity {
  final String userId;
  final String name;

  const UserEntity({required this.userId, required this.name});

  /// Whether both [userId] and [name] are non-empty.
  bool get isNotEmpty => userId.isNotEmpty && name.isNotEmpty;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserEntity && userId == other.userId && name == other.name;

  @override
  int get hashCode => Object.hash(userId, name);
}
