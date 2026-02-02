import 'package:clean_architecture_flutter/core/error/failure.dart';
import 'package:clean_architecture_flutter/core/use_cases/use_case.dart';
import 'package:clean_architecture_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class LoginUser implements UseCase<UseCase,LoginParams>{
  final AuthRepository authRepository;
  LoginUser(this.authRepository);

  @override
  Future<Either<Failure, dynamic>> call(LoginParams params) {
    return authRepository.login(params.email, params.password);
  }

}

class LoginParams {
  final String email;
  final String password;

  LoginParams(this.email, this.password);
}