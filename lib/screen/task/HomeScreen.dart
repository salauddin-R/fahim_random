import 'package:flutter/material.dart';
import 'package:task_manager/screen/task/taskAppBar.dart';
import '../../component/NewTaskList.dart';
import '../../component/ProgressTaskList.dart';
import '../../component/appBottomNav.dart';
import '../../component/cancelTaskList.dart';
import '../../component/completeTaskList.dart';
import '../../utils/utils.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  Map<String,String> profileData={"email":"","firstName":"","lastName":"","photo":"https://thepicturesdp.in/wp-content/uploads/2025/07/profile-picture-for-girls-casual-dress.jpg"};
  int NavigationIndex=0;
  void selectNavigation(int index){
    setState(() {
      NavigationIndex=index;
    });
  }
  List BottomItemList=[
    Newtasklist(),
    Progresstasklist(),
    Completetasklist(),
    Canceltasklist()
  ];
  RestoreUserData()async{
    String? email=await ReadUserData("email");
    String? firstName=await ReadUserData("firstName");
    String? lastName=await ReadUserData("lastName");
    String? photo=await ReadUserData("photo");
    setState(() {
      profileData={"email":"$email","firstName":"$firstName","lastName":"$lastName","photo":"$photo"};
    });
  }

  @override
  void initState() {
    RestoreUserData();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:taskAppBar(context,profileData),
      body: BottomItemList.elementAt(NavigationIndex),
      bottomNavigationBar: AppBottomNav(NavigationIndex,selectNavigation),
    );
  }
}
