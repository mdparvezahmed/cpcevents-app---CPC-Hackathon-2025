class UserModel {
  final String uid;
  final String fullName;
  final String email;
  final String phone;
  final String department;
  final String academicYear;
  final bool isApproved;
  final DateTime createdAt;
  final String? photoUrl;
  final bool isAdmin;

  UserModel({
    required this.uid,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.department,
    required this.academicYear,
    required this.isApproved,
    required this.createdAt,
    this.photoUrl,
    this.isAdmin = false,
  });

  factory UserModel.fromMap(String uid, Map<String, dynamic> data) {
    return UserModel(
      uid: uid,
      fullName: data['fullName'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'] ?? '',
      department: data['department'] ?? '',
      academicYear: data['academicYear'] ?? '',
      isApproved: data['isApproved'] ?? false,
      createdAt: DateTime.tryParse(data['createdAt'] ?? '') ?? DateTime.now(),
      photoUrl: data['photoUrl'],
      isAdmin: data['isAdmin'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'department': department,
      'academicYear': academicYear,
      'isApproved': isApproved,
      'createdAt': createdAt.toUtc().toIso8601String(),
      if (photoUrl != null) 'photoUrl': photoUrl,
      'isAdmin': isAdmin,
    };
  }

  UserModel copyWith({
    String? fullName,
    String? email,
    String? phone,
    String? department,
    String? academicYear,
    bool? isApproved,
    DateTime? createdAt,
    String? photoUrl,
    bool? isAdmin,
  }) {
    return UserModel(
      uid: uid,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      department: department ?? this.department,
      academicYear: academicYear ?? this.academicYear,
      isApproved: isApproved ?? this.isApproved,
      createdAt: createdAt ?? this.createdAt,
      photoUrl: photoUrl ?? this.photoUrl,
      isAdmin: isAdmin ?? this.isAdmin,
    );
  }
}
