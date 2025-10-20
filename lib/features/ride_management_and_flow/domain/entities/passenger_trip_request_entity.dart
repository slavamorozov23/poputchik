import 'package:equatable/equatable.dart';

class PassengerTripRequestEntity extends Equatable {
  final String passengerId;
  final DateTime creationTime;
  final DateTime lastActivityTime;
  final String departureAddress;
  final String destinationAddress;
  final double? desiredPrice;
  final bool allowPriceExceedance;
  final List<String> specialTags;
  final DateTime? desiredDepartureTime;
  final int? timeFlexibilityMinutes;

  const PassengerTripRequestEntity({
    required this.passengerId,
    required this.creationTime,
    required this.lastActivityTime,
    required this.departureAddress,
    required this.destinationAddress,
    this.desiredPrice,
    required this.allowPriceExceedance,
    this.specialTags = const [],
    this.desiredDepartureTime,
    this.timeFlexibilityMinutes,
  });

  @override
  List<Object?> get props => [
    passengerId,
    creationTime,
    lastActivityTime,
    departureAddress,
    destinationAddress,
    desiredPrice,
    allowPriceExceedance,
    specialTags,
    desiredDepartureTime,
    timeFlexibilityMinutes,
  ];
}
