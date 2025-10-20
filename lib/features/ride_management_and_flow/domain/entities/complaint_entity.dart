import 'package:equatable/equatable.dart';

class ComplaintEntity extends Equatable {
  final String id;
  final String? passengerContactInfo; // Из YDB, если необходимо
  final String reporterId; // ID того, кто подал жалобу (пассажир или водитель)
  final String targetId; // ID того, на кого подана жалоба
  final String? tripId;
  final DateTime creationTime;
  final String text;

  const ComplaintEntity({
    required this.id,
    this.passengerContactInfo,
    required this.reporterId,
    required this.targetId,
    this.tripId,
    required this.creationTime,
    required this.text,
  });

  @override
  List<Object?> get props => [
    id,
    passengerContactInfo,
    reporterId,
    targetId,
    tripId,
    creationTime,
    text,
  ];
}
