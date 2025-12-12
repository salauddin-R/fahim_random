import 'package:flutter/material.dart';
import '../../api/apiTaskClient.dart';
import '../../style/style.dart';

class CreateTaskScreen extends StatefulWidget {
  const CreateTaskScreen({super.key});

  @override
  State<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends State<CreateTaskScreen> {
  Map<String,String> fromValue={"title":"","description":"","status":"New"};
  bool loading=false;
  void importValue(Key,textValue){
    setState(() {
      fromValue.update(Key,(value)=>textValue);
    });
  }

  void callData()async{
    if(fromValue["title"]!.length==0){
      ErrorToast("Required Task Name");
    }
    else if(fromValue["description"]!.length==0){
      ErrorToast("Required Task Description");
    }
    else{
      setState(() {
        loading=true;
      });
      bool response=await CreateTaskRequest(fromValue);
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
        appBar: AppBar(
          title: Text("Create New Task"),
          centerTitle:true,
          backgroundColor: colorGreen,
        ),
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
                    Text("Add New Task",style: Head1Text(colorDarkBlue),),
                    SizedBox(height: 20,),
                    TextFormField(
                      onChanged:(value){
                        importValue("title",value);
                      },
                      decoration: AppInputDecoration("Task Name"),),
                    SizedBox(height: 20,),
                    TextFormField(
                      onChanged:(value){
                        importValue("description",value);
                      },
                      maxLines: 10,
                      decoration: AppInputDecoration("Task Description"),),
                    SizedBox(height: 20,),
                    ElevatedButton(onPressed:(){
                      callData();
                    },
                      style:AppButtonStyle(colorGreen),
                      child:Text("Add Task",style: ButtonTextStyle(),),
                    ),
                  ],
                ),
              ),
            ),
          ],
        )
    );
  }
}
