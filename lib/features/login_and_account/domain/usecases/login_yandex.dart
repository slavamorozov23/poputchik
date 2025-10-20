import 'package:dartz/dartz.dart';
import 'package:poputchik/features/login_and_account/domain/entities/account.dart';
import 'package:poputchik/features/login_and_account/domain/repositories/auth_repository.dart';

import '../../../../core/error/failure.dart';

class LoginYandex {
  final AuthRepository authRepository;

  LoginYandex(this.authRepository);

  Future<Either<Failure, AccountEntity>> execute(
    String uid,
    String name,
    String lastName,
    String phone,
  ) {
    return authRepository.loginYandex(uid, name, lastName, phone);
  }
}
