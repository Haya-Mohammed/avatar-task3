import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo/core/resources/manager_colors.dart';
import 'package:todo/core/resources/manager_font_size.dart';
import 'package:todo/core/resources/manager_height.dart';
import 'package:todo/core/resources/manager_strings.dart';
import 'package:todo/core/resources/manager_text_style.dart';
import 'package:todo/core/widgets/authentication_footer.dart';
import 'package:todo/core/widgets/authentication_header.dart';
import 'package:todo/core/widgets/main_button.dart';
import 'package:todo/core/widgets/text_field.dart';
import 'package:todo/features/login/presentation/controller/login_controller.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ManagerColors.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(ManagerHeight.h20),
        child: Column(
          children: [
            AuthenticationHeader(title: ManagerStrings.login),
            GetBuilder<LoginController>(
              builder: (controller) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      ManagerStrings.mobile,
                      style: mediumStyle(size: ManagerFontSize.s15),
                    ),
                    MainTextField(
                      controller: controller.mobile,
                      hint: ManagerStrings.mobile,
                    ),
                    SizedBox(height: ManagerHeight.h20),
                    Text(
                      ManagerStrings.password,
                      style: mediumStyle(size: ManagerFontSize.s15),
                    ),
                    MainTextField(
                      controller: controller.password,
                      hint: ManagerStrings.password,
                    ),
                    SizedBox(height: ManagerHeight.h40),
                    Center(
                      child: MainButton(
                        onPressed: () {
                          controller.login();
                        },
                        title: ManagerStrings.login,
                      ),
                    ),

                    AuthenticationFooter(
                      text: ManagerStrings.registerNow,
                      title: ManagerStrings.dontHaveAccount,
                      onPressed: () {
                        controller.navigateToRegister();
                      },
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
