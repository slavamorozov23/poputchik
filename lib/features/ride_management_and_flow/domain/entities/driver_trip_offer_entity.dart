import 'package:equatable/equatable.dart';

class DriverTripOfferEntity extends Equatable {
  final String id; // Идентификатор предложения/заявки водителя
  final String driverId;
  final DateTime creationTime;
  final DateTime departureTime;
  final String departureAddress;
  final String destinationAddress;
  final double price;
  final String? comment;
  final List<String> tags;

  const DriverTripOfferEntity({
    required this.id,
    required this.driverId,
    required this.creationTime,
    required this.departureTime,
    required this.departureAddress,
    required this.destinationAddress,
    required this.price,
    this.comment,
    this.tags = const [],
  });

  @override
  List<Object?> get props => [
    id,
    driverId,
    creationTime,
    departureTime,
    departureAddress,
    destinationAddress,
    price,
    comment,
    tags,
  ];
}
