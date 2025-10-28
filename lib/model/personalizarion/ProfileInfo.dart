class ProfileInfo {
  final int? userId;
  final String? fullName;
  final String? emailAddress;
  final String? phoneNumber;
  final String? photo;
  final String? coverPhoto;
  final bool? isActive;
  final String? role;
  final bool? isIndividual;
  final String? teamSize;
  final String? createdAt;

  ProfileInfo({
    this.userId,
    this.fullName,
    this.emailAddress,
    this.phoneNumber,
    this.photo,
    this.coverPhoto,
    this.isActive,
    this.role,
    this.isIndividual,
    this.teamSize,
    this.createdAt,
  });

  factory ProfileInfo.fromJson(Map<String, dynamic> json) {
    return ProfileInfo(
      userId: json['user_id'] ?? -1,
      fullName: json['full_name'],
      emailAddress: json['email_address'] ?? 'example@gmail.com',
      phoneNumber: json['phone_number'],
      photo: json['photo'],
      coverPhoto: json['cover_photo'],
      isActive: json['is_active'],
      role: json['role'],
      isIndividual: json['is_individual'],
      teamSize: json['team_size'],
      createdAt: json['created_at'] ?? '0',
    );
  }

  Map<String, dynamic> toJson() => {
    'user_id': userId,
    'full_name': fullName,
    'email_address': emailAddress,
    'phone_number': phoneNumber,
    'photo': photo,
    'cover_photo': coverPhoto,
    'is_active': isActive,
    'role': role,
    'is_individual': isIndividual,
    'team_size': teamSize,
    'created_at': createdAt,
  };
}
