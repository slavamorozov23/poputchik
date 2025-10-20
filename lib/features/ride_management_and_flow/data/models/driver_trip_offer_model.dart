import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

class DriverTripOfferModel extends DriverTripOfferEntity {
  const DriverTripOfferModel({
    required super.id,
    required super.driverId,
    required super.creationTime,
    required super.departureTime,
    required super.departureAddress,
    required super.destinationAddress,
    required super.price,
  });

  DriverTripOfferEntity toEntity() => DriverTripOfferEntity(
    id: id,
    driverId: driverId,
    creationTime: creationTime,
    departureTime: departureTime,
    departureAddress: departureAddress,
    destinationAddress: destinationAddress,
    price: price,
  );

  factory DriverTripOfferModel.fromEntity(DriverTripOfferEntity entity) {
    return DriverTripOfferModel(
      id: entity.id,
      driverId: entity.driverId,
      creationTime: entity.creationTime,
      departureTime: entity.departureTime,
      departureAddress: entity.departureAddress,
      destinationAddress: entity.destinationAddress,
      price: entity.price,
    );
  }
}
