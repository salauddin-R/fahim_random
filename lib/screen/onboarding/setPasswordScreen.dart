import 'package:flutter/material.dart';

import '../../style/style.dart';

class setPasswordScreen extends StatefulWidget {
  const setPasswordScreen({super.key});

  @override
  State<setPasswordScreen> createState() => _setPasswordScreenState();
}

class _setPasswordScreenState extends State<setPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor:Colors.grey,
        body:Stack(
          children: [
            ScreenBackground(context),
            Center(
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text("Set Password",style: Head1Text(colorDarkBlue),),
                    SizedBox(height: 1,),
                    Text("Minimum length of Password 8 character with latter and number combination",style: Head6Text(colorLightGray),),
                    SizedBox(height: 20,),
                    TextFormField(decoration: AppInputDecoration("Password"),),
                    SizedBox(height: 20,),
                    TextFormField(decoration: AppInputDecoration("Retype Password"),),
                    SizedBox(height: 20,),
                    ElevatedButton(onPressed:(){},
                      style:AppButtonStyle(colorGreen),
                      child:Text("conform",style: ButtonTextStyle(),),
                    )
                  ],
                ),
              ),
            ),
          ],
        )
    );
  }
}
