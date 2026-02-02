import 'package:clean_architecture_flutter/core/network/api_client.dart';
import 'package:clean_architecture_flutter/features/auth/data/data_sources/auth_remote_datasource.dart';
import 'package:clean_architecture_flutter/features/auth/data/models/user_model.dart';

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource{

  final ApiClient apiClient;
  AuthRemoteDatasourceImpl(this.apiClient);

  @override
  Future<UserModel> login({required String email, required String password}) async {
    var response=await apiClient.dio.post("/login", data: {"email": email, "password": password});
    return UserModel.fromJson(response.data);
  }

}