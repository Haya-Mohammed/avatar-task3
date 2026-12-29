import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo/core/routes/routes.dart';
import 'package:todo/features/login/data/data_source/login_data_source.dart';

class LoginController extends GetxController {
  TextEditingController mobile = TextEditingController();
  TextEditingController password = TextEditingController();

  void login() async{
    debugPrint("Login function");

    var result = await LoginDataSource.loginApi(mobile: mobile.text, password: password.text);

    print(result.token);
    print(result.userData.name);
    
  }

  void navigateToRegister() {
    Get.toNamed(Routes.register);
  }
}
