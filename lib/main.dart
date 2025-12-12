import 'package:flutter/material.dart';
import 'package:task_manager/screen/onboarding/emailVerificationScreen.dart';
import 'package:task_manager/screen/onboarding/loginScreen.dart';
import 'package:task_manager/screen/onboarding/pinVerificationScreen.dart';
import 'package:task_manager/screen/onboarding/registrationScreen.dart';
import 'package:task_manager/screen/onboarding/setPasswordScreen.dart';
import 'package:task_manager/screen/onboarding/splashScreen.dart';
import 'package:task_manager/screen/task/HomeScreen.dart';
import 'package:task_manager/screen/task/taskCreateScreen.dart';
import 'package:task_manager/utils/utils.dart';
void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  String? data=await ReadUserData("token");
  String FirstPage="/LoginScreen";
  if(data!=null){
    FirstPage="/Homescreen";
  }
    runApp(MyApp(FirstPage:FirstPage));
}

class MyApp extends StatelessWidget {
  final String FirstPage;
   MyApp({required this.FirstPage});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager',
     debugShowCheckedModeBanner: false,
     initialRoute:FirstPage,
      routes: {
        "/":(context)=>splashScreen(),
        "/setPasswordScreen":(context)=>setPasswordScreen(),
        "/registrationScreen":(context)=>registrationScreen(),
        "/Pinverificationscreen":(context)=>Pinverificationscreen(),
        "/LoginScreen":(context)=>LoginScreen(),
        "/EmailVerificationScreen":(context)=>EmailVerificationScreen(),
        "/Homescreen":(context)=>Homescreen(),
        "/CreateTaskScreen":(context)=>CreateTaskScreen(),
      },
    );
  }
}
