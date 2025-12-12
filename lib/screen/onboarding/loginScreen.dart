import 'package:flutter/material.dart';
import 'package:task_manager/style/style.dart';
import 'package:task_manager/main.dart';
import '../../api/apiOnBoardingClient.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}
class _LoginScreenState extends State<LoginScreen> {
  Map<String,String> fromValue={"email":"","password":""};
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
     else if(fromValue["password"]!.length==0){
       ErrorToast("Enter Your Password");
     }
     else{
       setState(() {
         loading=true;
       });
       bool response=await loginRequest(fromValue);
       if(response==true){
         Navigator.pushNamedAndRemoveUntil(context,"/Homescreen",(route)=>false);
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
            child:loading?CircularProgressIndicator():Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text("Get Started With",style: Head1Text(colorDarkBlue),),
                  SizedBox(height: 1,),
                  Text("Learn With Salauddin",style: Head6Text(colorLightGray),),
                  SizedBox(height: 20,),
                  TextFormField(
                    onChanged:(value){
                      importValue("email",value);
                    },
                    decoration: AppInputDecoration("Email Address"),),
                  SizedBox(height: 20,),
                  TextFormField(
                    onChanged:(value){
                      importValue("password",value);
                    },
                    decoration: AppInputDecoration("Password"),),
                  SizedBox(height: 20,),
                  ElevatedButton(onPressed:(){
                    callData();
                  },
                    style:AppButtonStyle(colorGreen),
                    child:Text("Login",style: ButtonTextStyle(),),
                  ),
                  SizedBox(height: 20,),
                  InkWell(
                   // onTap: ()=>Navigator.pushNamed(context,"/EmailVerificationScreen"),
                    child: Text("Forget Password?",style: Head7Text(colorLightGray),),
                  ),
                  SizedBox(height:10,),
                  InkWell(
                    onTap: ()=>Navigator.pushNamed(context,"/registrationScreen"),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Don't have a account. ",style: Head7Text(Colors.black),),
                        Text("Sign Up",style: Head7Text(colorGreen),),
                      ],
                    ),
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
