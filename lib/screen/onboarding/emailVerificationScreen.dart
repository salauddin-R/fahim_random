import 'package:flutter/material.dart';
import '../../api/apiOnBoardingClient.dart';
import '../../style/style.dart';

class EmailVerificationScreen extends StatefulWidget {
  const EmailVerificationScreen({super.key});

  @override
  State<EmailVerificationScreen> createState() => _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  Map<String,String> fromValue={"email":""};
  bool loading=false;
  void importValue(Key,textValue){
    setState(() {
      fromValue.update(Key,(value)=>textValue);
    });
  }

  void callData()async{
    if(fromValue["email"]!.length==0){
      ErrorToast("Enter Your Mail");
    }
    else{
      setState(() {
        loading=true;
      });
      bool response=await recoverEmailVerifyRequest(fromValue["email"]);
      if(response==true){
        Navigator.pushNamedAndRemoveUntil(context,"/Pinverificationscreen",(route)=>false);
      }
      else{
        setState(() {
          loading=false;
        });
      }
    }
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
                    Text("Your Email Address",style: Head1Text(colorDarkBlue),),
                    SizedBox(height: 1,),
                    Text("A 6 digit verification code will send to your email address",style: Head6Text(colorLightGray),),
                    SizedBox(height: 20,),
                    TextFormField(
                      onChanged: (value)=>importValue("email",value),
                      decoration: AppInputDecoration("Email Address"),),
                    SizedBox(height: 20,),
                    ElevatedButton(onPressed:(){
                      callData();
                    },
                      style:AppButtonStyle(colorGreen),
                      child:Text("Login",style: ButtonTextStyle(),),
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
