import 'package:flutter/material.dart';
import '../api/apiTaskClient.dart';
import '../screen/task/TaskList.dart';

class Completetasklist extends StatefulWidget {
  const Completetasklist({super.key});

  @override
  State<Completetasklist> createState() => _CompletetasklistState();
}

class _CompletetasklistState extends State<Completetasklist> {
  List taskList=[];
  bool loading=true;

  @override
  void initState() {
    // TODO: implement initState
    callData();
    super.initState();
  }

  callData()async{
    List data= await TaskListRequest("Completed");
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
