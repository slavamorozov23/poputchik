import 'package:poputchik/features/ride_management_and_flow/domain/domain.dart';

class ComplaintModel extends ComplaintEntity {
  const ComplaintModel({
    required super.id,
    required super.reporterId,
    required super.targetId,
    required super.creationTime,
    required super.text,
  });

  ComplaintEntity toEntity() => ComplaintEntity(
    id: id,
    reporterId: reporterId,
    targetId: targetId,
    creationTime: creationTime,
    text: text,
  );

  factory ComplaintModel.fromEntity(ComplaintEntity entity) {
    return ComplaintModel(
      id: entity.id,
      reporterId: entity.reporterId,
      targetId: entity.targetId,
      creationTime: entity.creationTime,
      text: entity.text,
    );
  }
}
