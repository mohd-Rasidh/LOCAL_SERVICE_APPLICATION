class ServiceCategory {
  final String id;
  final String name;
  final String iconCode;

  ServiceCategory({
    required this.id,
    required this.name,
    required this.iconCode,
  });

  factory ServiceCategory.fromMap(Map<String, dynamic> data, String documentId) {
    return ServiceCategory(
      id: documentId,
      name: data['name'] ?? '',
      iconCode: data['iconCode'] ?? '',
    );
  }
}
