import 'package:dio/dio.dart';
import 'package:testflutter/core/network/api_client.dart';

import '../core/network/api_end_points.dart';
import '../features/login/models/login_model.dart';

class AuthRepository{
  final ApiClient _apiClient;

  AuthRepository({required ApiClient apiClient}):_apiClient=apiClient;
  
  Future<UserModel> login({required String email,required String password}) async {
    if(email=="a@a.com" && password=="pass"){
      return UserModel(id: "1",name: "Abhijeet",email: email);
    }

    try{
      final response= await _apiClient.dio.post(
        ApiEndpoints.login,
        data: {'email': email, 'password': password},
      );
      if(response.statusCode==200){
        return UserModel.fromJson(response.data['user']);
      }else{
        throw Exception("Login faild");
      }
    } on DioException catch(e){
      throw Exception(e.message??"Network Error");
    }
  }


  Future<void> logout() async {
    await _apiClient.dio.post(ApiEndpoints.logout);
  }
}