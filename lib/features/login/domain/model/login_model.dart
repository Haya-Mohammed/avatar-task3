import 'package:todo/features/login/domain/model/user_data_model.dart';

class LoginModel {
  String token;
  UserDataModel userData;

  LoginModel({required this.token, required this.userData});

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];

    return LoginModel(
      token: data['access_token'],
      userData: UserDataModel.fromJson(data['user_data']),
    );
  }
}
