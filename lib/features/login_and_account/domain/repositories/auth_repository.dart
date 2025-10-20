import 'package:dartz/dartz.dart';
import 'package:poputchik/features/login_and_account/domain/entities/account.dart';
import '../../../../core/error/failure.dart';

abstract class AuthRepository {
  Future<Either<Failure, AccountEntity>> loginYandex(
    String uid,
    String name,
    String lastName,
    String phone,
  );
  Future<Either<Failure, void>> logout();
}
