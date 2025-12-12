import 'package:flutter/material.dart';
import '../api/apiTaskClient.dart';
import '../screen/task/TaskList.dart';

class Progresstasklist extends StatefulWidget {
  const Progresstasklist({super.key});

  @override
  State<Progresstasklist> createState() => _ProgresstasklistState();
}

class _ProgresstasklistState extends State<Progresstasklist> {
  List taskList=[];
  bool loading=true;

  @override
  void initState() {
    // TODO: implement initState
    callData();
    super.initState();
  }

  callData()async{
    List data= await TaskListRequest("Progress");
    setState(() {
      loading=false;
      taskList=data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body:loading?Center(child: CircularProgressIndicator(),):
        RefreshIndicator(child:taskList.isEmpty?Center(child: Text("There is no data"),):appListView(taskList,context,callData),
            onRefresh:()=>callData())
    );
  }
}
