import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../models/provider_model.dart';
import '../models/service_model.dart';
import '../models/booking_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // User Methods
  Future<void> createUser(UserModel user) async {
    await _db.collection('users').doc(user.id).set(user.toMap());
  }

  Future<UserModel?> getUser(String uid) async {
    var doc = await _db.collection('users').doc(uid).get();
    if (doc.exists) {
      return UserModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
    }
    return null;
  }

  // Provider Methods
  Future<void> createProvider(ProviderModel provider) async {
    await _db.collection('providers').doc(provider.id).set(provider.toMap());
  }

  Stream<List<ProviderModel>> getProviders() {
    return _db.collection('providers').snapshots().map((snapshot) => 
      snapshot.docs.map((doc) => ProviderModel.fromMap(doc.data(), doc.id)).toList()
    );
  }

  Stream<List<ProviderModel>> getProvidersByCategory(String category) {
    return _db.collection('providers')
      .where('profession', isEqualTo: category)
      .snapshots().map((snapshot) => 
        snapshot.docs.map((doc) => ProviderModel.fromMap(doc.data(), doc.id)).toList()
      );
  }

  // Service Methods
  Stream<List<ServiceCategory>> getServiceCategories() {
    return _db.collection('services').snapshots().map((snapshot) => 
      snapshot.docs.map((doc) => ServiceCategory.fromMap(doc.data(), doc.id)).toList()
    );
  }

  // Booking Methods
  Future<void> createBooking(BookingModel booking) async {
    await _db.collection('bookings').doc().set(booking.toMap());
  }

  Stream<List<BookingModel>> getUserBookings(String userId) {
    return _db.collection('bookings')
      .where('userId', isEqualTo: userId)
      .orderBy('date', descending: true)
      .snapshots().map((snapshot) => 
        snapshot.docs.map((doc) => BookingModel.fromMap(doc.data(), doc.id)).toList()
      );
  }
}
