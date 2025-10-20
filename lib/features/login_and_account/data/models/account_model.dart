import 'package:poputchik/features/login_and_account/domain/entities/account.dart';

class AccountModel extends AccountEntity {
  const AccountModel({
    required super.uid,
    required super.lastReportUid,
    required super.lastTripUid,
    required super.reportCount,
    required super.raiting,
    required super.tripCount,
    required super.lastActivity,
    required super.phone,
    required super.name,
    required super.lastName,
    required super.registerAddress,
    required super.lastAddress,
    required super.lastTripAddress,
  });

  AccountEntity toEntity() => AccountEntity(
    uid: uid,
    lastReportUid: lastReportUid,
    lastTripUid: lastTripUid,
    reportCount: reportCount,
    raiting: raiting,
    tripCount: tripCount,
    lastActivity: lastActivity,
    phone: phone,
    name: name,
    lastName: lastName,
    registerAddress: registerAddress,
    lastAddress: lastAddress,
    lastTripAddress: lastTripAddress,
  );

  factory AccountModel.fromEntity(AccountEntity entity) {
    return AccountModel(
      uid: entity.uid,
      lastReportUid: entity.lastReportUid,
      lastTripUid: entity.lastTripUid,
      reportCount: entity.reportCount,
      raiting: entity.raiting,
      tripCount: entity.tripCount,
      lastActivity: entity.lastActivity,
      phone: entity.phone,
      name: entity.name,
      lastName: entity.lastName,
      registerAddress: entity.registerAddress,
      lastAddress: entity.lastAddress,
      lastTripAddress: entity.lastTripAddress,
    );
  }
}
