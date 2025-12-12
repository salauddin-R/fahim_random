import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:task_manager/style/style.dart';
import '../utils/utils.dart';

var BaseURL="https://task.teamrabbil.com/api/v1";
var requestHeader={"content-type":"application/json"};

Future<bool> loginRequest(formValue)async{
  var Url=Uri.parse("${BaseURL}/login");
  var requestbody=json.encode(formValue);
  var response=await http.post(Url,headers: requestHeader,body:requestbody);
  var responseBody=json.decode(response.body);
  if(response.statusCode==200 && responseBody["status"]=="success"){
   SuccessToast("Login Request Successful");
   await  WriteUserData(responseBody);
   return true;
  }
  else{
    ErrorToast("Login Request Failed");
    return false;
  }
}

Future<bool> registrationRequest(formValue)async{
  var Url=Uri.parse("${BaseURL}/registration");
  var requestbody=json.encode(formValue);
  var response=await http.post(Url,headers: requestHeader,body: requestbody);
  var responseBody=json.decode(response.body);
  if(response.statusCode==200 && responseBody["status"]=="success"){
    SuccessToast("Registration Request Successful");
    return true;
  }
  else{
    ErrorToast("Registration Request Failed");
    return false;
  }
}

Future<bool> resetPasswordRequest(formValue)async{
  var Url=Uri.parse("${BaseURL}/RecoverResetPass");
  var requestbody=json.encode(formValue);
  var response=await http.post(Url,headers: requestHeader,body: requestbody);
  var responseBody=json.decode(response.body);
  if(response.statusCode==200 && responseBody["status"]){
    SuccessToast("Reset Password Request Successful");
    return true;
  }
  else{
    ErrorToast("Reset Password Request Failed");
    return false;
  }
}

Future<bool> recoverEmailVerifyRequest(email)async{
  var Url=Uri.parse("${BaseURL}/RecoverVerifyEmail/${email}");
  var response=await http.get(Url,headers: requestHeader);
  var responseBody=json.decode(response.body);
  if(response.statusCode==200 && responseBody["status"]=="success"){
    SuccessToast("Email Verification Request Successful");
    WriteEmailVerification(email);
    return true;
  }
  else{
    ErrorToast("Email Verification Request Failed");
    return false;
  }
}

Future<bool> recoverOTPVerifyRequest(email,OTP)async{
  var Url=Uri.parse("${BaseURL}/RecoverVerifyEmail/${email}/${OTP}");
  var response=await http.get(Url,headers: requestHeader);
  var responseBody=json.decode(response.body);
  if(response.statusCode==200 && responseBody["status"]){
    SuccessToast("OTP Verification Request Successful");
    return true;
  }
  else{
    ErrorToast("OTP Verification Verification Request Failed");
    return false;
  }
}

