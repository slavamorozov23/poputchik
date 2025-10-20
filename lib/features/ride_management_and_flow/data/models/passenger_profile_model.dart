import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

class PassengerProfileModel extends PassengerProfileEntity {
  const PassengerProfileModel({
    required super.id,
    required super.complaintsCount,
    required super.tripsCount,
    required super.phoneNumber,
    required super.name,
  });
  PassengerProfileEntity toEntity() => PassengerProfileEntity(
    id: id,
    complaintsCount: complaintsCount,
    tripsCount: tripsCount,
    phoneNumber: phoneNumber,
    name: name,
  );
  factory PassengerProfileModel.fromEntity(PassengerProfileEntity entity) {
    return PassengerProfileModel(
      id: entity.id,
      complaintsCount: entity.complaintsCount,
      tripsCount: entity.tripsCount,
      phoneNumber: entity.phoneNumber,
      name: entity.name,
    );
  }
}
