import 'package:clean_architecture_flutter/core/error/failure.dart';
import 'package:clean_architecture_flutter/features/auth/data/data_sources/auth_remote_datasource.dart';
import 'package:clean_architecture_flutter/features/auth/domain/entities/user.dart';
import 'package:clean_architecture_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class AuthRepositoryImpl implements AuthRepository{
  final AuthRemoteDatasource authRemoteDatasource;
  AuthRepositoryImpl(this.authRemoteDatasource);
  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    try{
      var res=await authRemoteDatasource.login(email: email, password: password);
      return Right(res);
    }catch(e){
      return Left(ServerFailure());
    }
  }
}