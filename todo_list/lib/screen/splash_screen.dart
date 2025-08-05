import 'dart:async';
import 'package:flutter/material.dart';
import 'package:todo_list/screen/todotask.dart';

class MySplash extends StatefulWidget {
  const MySplash({super.key});

  @override
  State<MySplash> createState() => _MySplashState();
}

class _MySplashState extends State<MySplash> {
  @override
  void initState() {
    super.initState();
    Timer.periodic(Duration(seconds: 3), (timer) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ToDoTask(),));
    },);
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      body:Center(
        child: CircleAvatar(
          maxRadius:85,
          backgroundColor: Colors.green,
          child: Text("To DoList")
        ),
      ),
    ));
  }
}
