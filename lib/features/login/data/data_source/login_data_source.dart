import 'package:dio/dio.dart';
import 'package:todo/constants/request_constants/request_constants.dart';
import 'package:todo/constants/request_constants/request_constants_endpoints.dart';

class LoginDataSource {
  static void loginApi({required String mobile, required String password}) async {
    Dio dio = Dio();
    var response = await dio.post(
      RequestConstantsEndpoints.login,
      data: {
        RequestConstants.mobile: mobile,
        RequestConstants.password: password ,
      },
    );
  }
}
