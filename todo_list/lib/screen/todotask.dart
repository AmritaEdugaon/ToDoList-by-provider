import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../my provider/task_provider.dart';
class ToDoTask extends StatefulWidget {
  const ToDoTask({super.key});

  @override
  State<ToDoTask> createState() => _ToDoTaskState();
}

class _ToDoTaskState extends State<ToDoTask> {
  @override

  Widget build(BuildContext context) {
    var provider=Provider.of<TaskProvider>(context);
    return SafeArea(child: Scaffold(
      appBar: AppBar(
        backgroundColor: CupertinoColors.activeGreen,
        title: Text("Add User",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.black),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: provider.users.length,
          itemBuilder: (context, index) {
            return ListTile(
              shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10)),
              tileColor: Colors.blue.shade200,
              title: Text(provider.users[index].name),
              subtitle: Text(provider.users[index].email),

              trailing: IconButton(onPressed: () {
               provider.delete(index);
              }, icon: Icon(Icons.delete,color: Colors.red,),
            ),);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: () {
        showModalBottomSheet(context: context, builder: (context) {
          return
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              child: Column(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  TextFormField(
                    controller: provider.nameController,
                    decoration: InputDecoration(
                        hintText: "Enter Your Name",
                       prefixIcon: Icon(Icons.person,color: Colors.blueGrey,),
                    ),
                  ),
                  TextFormField(
                    controller: provider.emailController,
                    decoration: InputDecoration(
                        hintText: "Enter Your Email",
                        prefixIcon: Icon(Icons.email,color: Colors.blueGrey,)
                    ),
                  ),
                  ElevatedButton(onPressed: () {
                    provider.addTask(context);
                  }, child: Text("Add")),
                ],
              ),
            ),
          );
        },);
      },child: Icon(Icons.add,color: Colors.black,),
      ),
    ));

  }
}
