import 'package:cloud_firestore/cloud_firestore.dart';

/// Represents a single booking between a client and a barber.
/// Stored in the 'appointments' collection in Firestore.
class AppointmentModel {
  final String id;
  final String clientId;
  final String clientName;
  final String barberId;
  final String barberName;
  final String serviceName;
  final double price;
  final DateTime dateTime;
  final String status; // 'pending', 'confirmed', 'completed', 'cancelled', 'declined'
  final DateTime? createdAt;

  AppointmentModel({
    required this.id,
    required this.clientId,
    required this.clientName,
    required this.barberId,
    required this.barberName,
    required this.serviceName,
    required this.price,
    required this.dateTime,
    required this.status,
    this.createdAt,
  });

  /// Build from a Firestore document snapshot.
  factory AppointmentModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AppointmentModel(
      id: doc.id,
      clientId: data['clientId'] ?? '',
      clientName: data['clientName'] ?? '',
      barberId: data['barberId'] ?? '',
      barberName: data['barberName'] ?? '',
      serviceName: data['serviceName'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      dateTime: (data['dateTime'] as Timestamp).toDate(),
      status: data['status'] ?? 'pending',
      createdAt: data['createdAt'] != null
          ? (data['createdAt'] as Timestamp).toDate()
          : null,
    );
  }

  /// Build from a plain map (e.g. when constructing locally before saving).
  factory AppointmentModel.fromMap(Map<String, dynamic> data, String id) {
    return AppointmentModel(
      id: id,
      clientId: data['clientId'] ?? '',
      clientName: data['clientName'] ?? '',
      barberId: data['barberId'] ?? '',
      barberName: data['barberName'] ?? '',
      serviceName: data['serviceName'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      dateTime: (data['dateTime'] as Timestamp).toDate(),
      status: data['status'] ?? 'pending',
      createdAt: data['createdAt'] != null
          ? (data['createdAt'] as Timestamp).toDate()
          : null,
    );
  }

  /// Convert to a map for writing to Firestore.
  /// (id is not included — it's the document id, not a field)
  Map<String, dynamic> toMap() {
    return {
      'clientId': clientId,
      'clientName': clientName,
      'barberId': barberId,
      'barberName': barberName,
      'serviceName': serviceName,
      'price': price,
      'dateTime': Timestamp.fromDate(dateTime),
      'status': status,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
    };
  }

  /// Returns a copy with some fields replaced — handy for status updates.
  AppointmentModel copyWith({
    String? clientId,
    String? clientName,
    String? barberId,
    String? barberName,
    String? serviceName,
    double? price,
    DateTime? dateTime,
    String? status,
  }) {
    return AppointmentModel(
      id: id,
      clientId: clientId ?? this.clientId,
      clientName: clientName ?? this.clientName,
      barberId: barberId ?? this.barberId,
      barberName: barberName ?? this.barberName,
      serviceName: serviceName ?? this.serviceName,
      price: price ?? this.price,
      dateTime: dateTime ?? this.dateTime,
      status: status ?? this.status,
      createdAt: createdAt,
    );
  }
}