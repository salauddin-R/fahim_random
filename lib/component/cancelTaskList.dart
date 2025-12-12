import 'package:flutter/material.dart';
import '../api/apiTaskClient.dart';
import '../screen/task/TaskList.dart';


class Canceltasklist extends StatefulWidget {
  const Canceltasklist({super.key});

  @override
  State<Canceltasklist> createState() => _CanceltasklistState();
}

class _CanceltasklistState extends State<Canceltasklist> {
  List taskList=[];
  bool loading=true;

  @override
  void initState() {
    // TODO: implement initState
    callData();
    super.initState();
  }

  callData()async{
    List data= await TaskListRequest("Canceled");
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
