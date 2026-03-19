class UserModel {
  final String id;
  final String email;
  final String name;
  final String? phone;
  final String? profileImageUrl;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    this.phone,
    this.profileImageUrl,
  });

  factory UserModel.fromMap(Map<String, dynamic> data, String documentId) {
    return UserModel(
      id: documentId,
      email: data['email'] ?? '',
      name: data['name'] ?? '',
      phone: data['phone'],
      profileImageUrl: data['profileImageUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'name': name,
      'phone': phone,
      'profileImageUrl': profileImageUrl,
    };
  }
}
