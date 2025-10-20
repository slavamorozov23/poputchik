import 'package:equatable/equatable.dart';

class DriverProfileEntity extends Equatable {
  final String id;
  final String? lastTripId;
  final String? lastComplaintId;
  final int complaintsCount;
  final double? rating;
  final int tripsCount;
  final DateTime? lastActivityTime;
  final DateTime? lastCountersResetTime;
  final String phoneNumber;
  final String name;
  final String? registrationAddress;
  final String? lastKnownLocation;
  final String? lastKnownDestination;

  const DriverProfileEntity({
    required this.id,
    this.lastTripId,
    this.lastComplaintId,
    required this.complaintsCount,
    this.rating,
    required this.tripsCount,
    this.lastActivityTime,
    this.lastCountersResetTime,
    required this.phoneNumber,
    required this.name,
    this.registrationAddress,
    this.lastKnownLocation,
    this.lastKnownDestination,
  });

  @override
  List<Object?> get props => [
    id,
    lastTripId,
    lastComplaintId,
    complaintsCount,
    rating,
    tripsCount,
    lastActivityTime,
    lastCountersResetTime,
    phoneNumber,
    name,
    registrationAddress,
    lastKnownLocation,
    lastKnownDestination,
  ];
}
