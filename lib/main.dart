import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:todo/core/routes/routes.dart';
import 'package:todo/features/register/presentation/view/register_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'ToDo App',
      home: RegisterView(),
      onGenerateRoute: RouteGenerator.getRoute,
      initialRoute: Routes.login
    );
  }
}


// Tasks (View tasks as list view , Floating action button )