import 'package:flutter/material.dart';
import 'package:task_manager/style/style.dart';

class splashScreen extends StatefulWidget {
  const splashScreen({super.key});

  @override
  State<splashScreen> createState() => _splashScreenState();
}

class _splashScreenState extends State<splashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorWhite,
      body: Center(
        child:Image.asset("assets/images/logoS.png",width: 230,height: 200,fit: BoxFit.fill,),
      ),
    );
  }
}
