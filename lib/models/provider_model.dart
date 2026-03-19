class ProviderModel {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? profileImageUrl;
  final String profession; // e.g., Electrician, Plumber
  final double rating;
  final double lat;
  final double lng;

  ProviderModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.profileImageUrl,
    required this.profession,
    this.rating = 0.0,
    required this.lat,
    required this.lng,
  });

  factory ProviderModel.fromMap(Map<String, dynamic> data, String documentId) {
    return ProviderModel(
      id: documentId,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'],
      profileImageUrl: data['profileImageUrl'],
      profession: data['profession'] ?? '',
      rating: (data['rating'] ?? 0.0).toDouble(),
      lat: (data['lat'] ?? 0.0).toDouble(),
      lng: (data['lng'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'profileImageUrl': profileImageUrl,
      'profession': profession,
      'rating': rating,
      'lat': lat,
      'lng': lng,
    };
  }
}
