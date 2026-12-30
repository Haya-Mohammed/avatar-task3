import 'package:todo/features/login/domain/model/user_data_model.dart';

class RegisterModel {
  String token;
  UserDataModel userData;

  RegisterModel({required this.token, required this.userData});

  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];

    return RegisterModel(
      token: data['access_token'],
      userData: UserDataModel.fromJson(data['user_data']),
    );
  }
}
