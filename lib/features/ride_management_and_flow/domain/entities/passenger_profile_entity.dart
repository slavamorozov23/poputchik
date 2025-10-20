import 'package:equatable/equatable.dart';

class PassengerProfileEntity extends Equatable {
  final String id;
  final String? lastComplaintId;
  final String? lastTripId;
  final int complaintsCount;
  final double? rating;
  final int tripsCount;
  final DateTime? lastActivityTime;
  final String phoneNumber;
  final String name;
  final String? registrationAddress;
  final String? lastKnownLocation;
  final String? lastKnownDestination;

  const PassengerProfileEntity({
    required this.id,
    this.lastComplaintId,
    this.lastTripId,
    required this.complaintsCount,
    this.rating,
    required this.tripsCount,
    this.lastActivityTime,
    required this.phoneNumber,
    required this.name,
    this.registrationAddress,
    this.lastKnownLocation,
    this.lastKnownDestination,
  });

  @override
  List<Object?> get props => [
    id,
    lastComplaintId,
    lastTripId,
    complaintsCount,
    rating,
    tripsCount,
    lastActivityTime,
    phoneNumber,
    name,
    registrationAddress,
    lastKnownLocation,
    lastKnownDestination,
  ];
}
