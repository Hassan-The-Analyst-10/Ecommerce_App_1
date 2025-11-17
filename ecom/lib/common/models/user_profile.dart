class UserProfile {
  final String name;
  final String email;
  final String phone;
  final String address;
  final String avatarPath;

  const UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.avatarPath,
  });

  UserProfile copyWith({
    String? name,
    String? email,
    String? phone,
    String? address,
    String? avatarPath,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      avatarPath: avatarPath ?? this.avatarPath,
    );
  }
}
