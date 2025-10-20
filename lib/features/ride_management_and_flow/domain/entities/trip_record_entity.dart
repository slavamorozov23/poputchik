import 'package:equatable/equatable.dart';
import 'enums.dart';

class TripRecordEntity extends Equatable {
  final String id;
  final String driverId;
  final String passengerId;
  final String? complaintId;
  final String? passengerReviewId;
  final String? driverReviewId;
  final DateTime startTime;
  final DateTime departureTime;
  final String driverDepartureAddress;
  final String passengerDepartureAddress;
  final String driverDestinationAddress;
  final String passengerDestinationAddress;
  final double price;
  final String? driverComment;
  final TripStatusEntity status;

  const TripRecordEntity({
    required this.id,
    required this.driverId,
    required this.passengerId,
    this.complaintId,
    this.passengerReviewId,
    this.driverReviewId,
    required this.startTime,
    required this.departureTime,
    required this.driverDepartureAddress,
    required this.passengerDepartureAddress,
    required this.driverDestinationAddress,
    required this.passengerDestinationAddress,
    required this.price,
    this.driverComment,
    required this.status,
  });

  @override
  List<Object?> get props => [
    id,
    driverId,
    passengerId,
    complaintId,
    passengerReviewId,
    driverReviewId,
    startTime,
    departureTime,
    driverDepartureAddress,
    passengerDepartureAddress,
    driverDestinationAddress,
    passengerDestinationAddress,
    price,
    driverComment,
    status,
  ];
}
