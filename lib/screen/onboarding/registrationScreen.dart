import 'package:flutter/material.dart';
import '../../api/apiOnBoardingClient.dart';
import '../../style/style.dart';

class registrationScreen extends StatefulWidget {
  const registrationScreen({super.key});

  @override
  State<registrationScreen> createState() => _registrationScreenState();
}

class _registrationScreenState extends State<registrationScreen> {
  Map<String,String> fromValue={"email":"","firstName":"","lastName":"","mobile":"","password":"","photo":"","conformPassword":"",};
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
    else if(fromValue["firstName"]!.length==0){
      ErrorToast("Enter Your First Name");
    }
    else if(fromValue["lastName"]!.length==0){
      ErrorToast("Enter Your Last Name");
    }
    else if(fromValue["mobile"]!.length!=11){
      ErrorToast("Enter Your Mobile Number");
    }
    else if(fromValue["password"]!.length==0){
      ErrorToast("Enter Your Password");
    }
    else if(fromValue["photo"]!.length==0){
      ErrorToast("Enter Your Photo");
    }
    else if(fromValue["password"]!=fromValue["conformPassword"]){
      ErrorToast("Password and conform Password should be same");
    }
    else{
      setState(() {
        loading=true;
      });
      bool response=await registrationRequest(fromValue);
      if(response==true){
        Navigator.pushNamedAndRemoveUntil(context,"/LoginScreen",(route)=>false);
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
              child:loading?CircularProgressIndicator(): Padding(
                padding: const EdgeInsets.all(30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text("Join With Us",style: Head1Text(colorDarkBlue),),
                    SizedBox(height: 20,),
                    TextFormField(
                      onChanged: (value){importValue("email",value);},
                      decoration: AppInputDecoration("Email Address"),),
                    SizedBox(height: 20,),
                    TextFormField(
                      onChanged: (value){importValue("firstName",value);},
                      decoration: AppInputDecoration("First Name"),),
                    SizedBox(height: 20,),
                    TextFormField(
                      onChanged: (value){importValue("lastName",value);},
                      decoration: AppInputDecoration("Last Name"),),
                    SizedBox(height: 20,),
                    TextFormField(
                      onChanged: (value){importValue("mobile",value);},
                      decoration: AppInputDecoration("Mobile"),),
                    SizedBox(height: 20,),
                    TextFormField(
                      onChanged: (value){importValue("photo",value);},
                      decoration: AppInputDecoration("Photo"),),

                    SizedBox(height: 20,),
                    TextFormField(
                      onChanged: (value){importValue("password",value);},
                      decoration: AppInputDecoration("Password"),),
                    SizedBox(height: 20,),
                    TextFormField(
                      onChanged: (value){importValue("conformPassword",value);},
                      decoration: AppInputDecoration("Conform Password"),),
                    SizedBox(height: 20,),
                    ElevatedButton(onPressed:(){
                      callData();
                    },
                      style:AppButtonStyle(colorGreen),
                      child:Text("Registration",style: ButtonTextStyle(),),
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
