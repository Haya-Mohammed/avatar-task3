import 'package:flutter/material.dart';
import 'package:todo/core/resources/manager_colors.dart';
import 'package:todo/core/resources/manager_radius.dart';
import 'package:todo/core/resources/manager_text_style.dart';

class MainButton extends StatelessWidget {
  String? title;
  Color? color;
  Widget? child;
  TextStyle? textStyle;
  double? width;
  double? height;
  double? radius;
  VoidCallback? onPressed;
  bool isLoading = false;

  MainButton({
    this.title,
    this.color,
    this.child,
    this.textStyle,
    this.width,
    this.height,
    this.radius,
    this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      color: color ?? ManagerColors.primaryColor,
      minWidth: width,
      height: height,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius ?? ManagerRadius.r10),
      ),
      child: isLoading
          ? CircularProgressIndicator()
          : child ?? Text(title ?? "", style: textStyle ?? mediumStyle(color: ManagerColors.buttonsTextColor)),
    );
  }
}
