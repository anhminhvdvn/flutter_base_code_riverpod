class UserEntity {
  const UserEntity({required this.id, required this.email, this.name = '', this.avatar = ''});

  final String id;
  final String email;
  final String name;
  final String avatar;
}
