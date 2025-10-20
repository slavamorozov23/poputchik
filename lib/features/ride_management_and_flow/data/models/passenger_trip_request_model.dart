import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

class PassengerTripRequestModel extends PassengerTripRequestEntity {
  const PassengerTripRequestModel({
    required super.passengerId,
    required super.creationTime,
    required super.lastActivityTime,
    required super.departureAddress,
    required super.destinationAddress,
    required super.allowPriceExceedance,
  });

  PassengerTripRequestEntity toEntity() => PassengerTripRequestEntity(
    passengerId: passengerId,
    creationTime: creationTime,
    lastActivityTime: lastActivityTime,
    departureAddress: departureAddress,
    destinationAddress: destinationAddress,
    allowPriceExceedance: allowPriceExceedance,
  );

  factory PassengerTripRequestModel.fromEntity(
    PassengerTripRequestEntity entity,
  ) {
    return PassengerTripRequestModel(
      passengerId: entity.passengerId,
      creationTime: entity.creationTime,
      lastActivityTime: entity.lastActivityTime,
      departureAddress: entity.departureAddress,
      destinationAddress: entity.destinationAddress,
      allowPriceExceedance: entity.allowPriceExceedance,
    );
  }
}
