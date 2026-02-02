import 'package:dio/dio.dart';
class ApiClient {
  final Dio dio;
  ApiClient():dio = Dio(BaseOptions(baseUrl: "https://api.example.com",connectTimeout: Duration(seconds: 60)));
}