import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

class TripRecordModel extends TripRecordEntity {
  const TripRecordModel({
    required super.id,
    required super.driverId,
    required super.passengerId,
    required super.startTime,
    required super.departureTime,
    required super.driverDepartureAddress,
    required super.passengerDepartureAddress,
    required super.driverDestinationAddress,
    required super.passengerDestinationAddress,
    required super.price,
    required super.status,
  });
  TripRecordEntity toEntity() => TripRecordEntity(
    id: id,
    driverId: driverId,
    passengerId: passengerId,
    startTime: startTime,
    departureTime: departureTime,
    driverDepartureAddress: driverDepartureAddress,
    passengerDepartureAddress: passengerDepartureAddress,
    driverDestinationAddress: driverDestinationAddress,
    passengerDestinationAddress: passengerDestinationAddress,
    price: price,
    status: status,
  );
  factory TripRecordModel.fromEntity(TripRecordEntity entity) {
    return TripRecordModel(
      id: entity.id,
      driverId: entity.driverId,
      passengerId: entity.passengerId,
      startTime: entity.startTime,
      departureTime: entity.departureTime,
      driverDepartureAddress: entity.driverDepartureAddress,
      passengerDepartureAddress: entity.passengerDepartureAddress,
      driverDestinationAddress: entity.driverDestinationAddress,
      passengerDestinationAddress: entity.passengerDestinationAddress,
      price: entity.price,
      status: entity.status,
    );
  }
}
