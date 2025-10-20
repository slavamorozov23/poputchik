import 'package:dartz/dartz.dart';
import 'package:poputchik/features/login_and_account/domain/repositories/auth_repository.dart';

import '../../../../core/error/failure.dart';

class Logout {
  final AuthRepository authRepository;

  Logout(this.authRepository);

  Future<Either<Failure, void>> execute() {
    return authRepository.logout();
  }
}
