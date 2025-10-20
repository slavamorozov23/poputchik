import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

class DriverProfileModel extends DriverProfileEntity {
  const DriverProfileModel({
    required super.id,
    required super.complaintsCount,
    required super.tripsCount,
    required super.phoneNumber,
    required super.name,
  });

  DriverProfileEntity toEntity() => DriverProfileEntity(
    id: id,
    complaintsCount: complaintsCount,
    tripsCount: tripsCount,
    phoneNumber: phoneNumber,
    name: name,
  );

  factory DriverProfileModel.fromEntity(DriverProfileEntity entity) {
    return DriverProfileModel(
      id: entity.id,
      complaintsCount: entity.complaintsCount,
      tripsCount: entity.tripsCount,
      phoneNumber: entity.phoneNumber,
      name: entity.name,
    );
  }
}
