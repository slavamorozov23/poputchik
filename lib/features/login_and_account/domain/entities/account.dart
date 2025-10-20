// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class AccountEntity extends Equatable {
  final String uid;
  final String lastReportUid;
  final String lastTripUid;
  final int reportCount;
  final double raiting;
  final int tripCount;
  final DateTime lastActivity;
  final String phone;
  final String name;
  final String lastName;
  final String registerAddress;
  final String lastAddress;
  final String lastTripAddress;

  const AccountEntity({
    required this.uid,
    required this.lastReportUid,
    required this.lastTripUid,
    required this.reportCount,
    required this.raiting,
    required this.tripCount,
    required this.lastActivity,
    required this.phone,
    required this.name,
    required this.lastName,
    required this.registerAddress,
    required this.lastAddress,
    required this.lastTripAddress,
  });

  @override
  List<Object> get props {
    return [
      uid,
      lastReportUid,
      lastTripUid,
      reportCount,
      raiting,
      tripCount,
      lastActivity,
      phone,
      name,
      lastName,
      registerAddress,
      lastAddress,
      lastTripAddress,
    ];
  }
}
