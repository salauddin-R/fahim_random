import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../style/style.dart';
import '../../utils/utils.dart';

class Pinverificationscreen extends StatefulWidget {
  const Pinverificationscreen({super.key});

  @override
  State<Pinverificationscreen> createState() => _PinverificationscreenState();
}

class _PinverificationscreenState extends State<Pinverificationscreen> {
  String? emaildata="";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    caldata();
  }
  caldata()async{
    String? data=await ReadUserData("emailVerification");
    setState(() {
      emaildata=data;
    });
  }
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
                    Text("Pin Varification",style: Head1Text(colorDarkBlue),),
                    SizedBox(height: 1,),
                    Text("A 6 digit pin has been send to your mobile number",style: Head6Text(colorLightGray),),
                    SizedBox(height: 20,),
                    PinCodeTextField(appContext:context, length:6,
                      pinTheme: AppOTPStyle(),
                      animationType: AnimationType.fade,
                      animationDuration: Duration(milliseconds: 300),
                      enableActiveFill: true,
                      onCompleted: (v){

                      },
                      onChanged: (value){},
                    ),
                    SizedBox(height: 20,),
                    ElevatedButton(onPressed:(){},
                      style:AppButtonStyle(colorGreen),
                      child:Text("Verify",style: ButtonTextStyle(),),
                    ),
                    SizedBox(height: 20,),
                    Text("$emaildata")
                  ],
                ),
              ),
            ),
          ],
        )
    );
  }
}
