import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo/core/routes/routes.dart';
import 'package:todo/features/register/data/data_source/register_data_source.dart';
import 'package:todo/features/register/data/request/register_request.dart';

class RegisterController extends GetxController {
  TextEditingController name = TextEditingController();
  TextEditingController mobile = TextEditingController();
  TextEditingController password = TextEditingController();

  void register() async {
    try {
      var result = await RegisterDataSource.registerApi(
        request: RegisterRequest(
          mobile: mobile.text,
          password: password.text,
          passwordConfirmation: password.text,
          name: name.text,
          role: "user",
        ),
      );
    } on DioException catch (e) {
      debugPrint("Error in register");
      debugPrint(e.response?.data.toString());
    }
  }

  void navigateToLogin() {
    Get.toNamed(Routes.login);
  }
}
