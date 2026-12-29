import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo/constants/request_constants/request_constants.dart';
import 'package:todo/constants/request_constants/request_constants_endpoints.dart';
import 'package:todo/core/routes/routes.dart';

class RegisterController extends GetxController {
  TextEditingController name = TextEditingController();
  TextEditingController mobile = TextEditingController();
  TextEditingController password = TextEditingController();

  void register() async {
    try {
      debugPrint("Register");
      Dio dio = Dio();
      var response = await dio.post(
        RequestConstantsEndpoints.register,
        data: {
          RequestConstants.name: name.text,
          RequestConstants.mobile: mobile.text,
          RequestConstants.password: password.text,
          RequestConstants.passwordConfirmation: password.text,
          RequestConstants.role: "user",
        },
      );
      debugPrint("Regsiter Data");
      print(response.data);
    } on DioException catch (e) {
      debugPrint("Error in register");
      debugPrint(e.response?.data.toString());
    }
  }

  void navigateToLogin() {
    Get.toNamed(Routes.login);
  }
}
