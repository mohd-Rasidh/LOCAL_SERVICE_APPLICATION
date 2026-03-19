import 'package:cloud_firestore/cloud_firestore.dart';

class BookingModel {
  final String id;
  final String userId;
  final String providerId;
  final String serviceName;
  final DateTime date;
  final String status; // pending, accepted, completed, rejected

  BookingModel({
    required this.id,
    required this.userId,
    required this.providerId,
    required this.serviceName,
    required this.date,
    required this.status,
  });

  factory BookingModel.fromMap(Map<String, dynamic> data, String documentId) {
    return BookingModel(
      id: documentId,
      userId: data['userId'] ?? '',
      providerId: data['providerId'] ?? '',
      serviceName: data['serviceName'] ?? '',
      date: data['date'] != null ? (data['date'] as Timestamp).toDate() : DateTime.now(),
      status: data['status'] ?? 'pending',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'providerId': providerId,
      'serviceName': serviceName,
      'date': Timestamp.fromDate(date),
      'status': status,
    };
  }
}
