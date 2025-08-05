import 'package:flutter/cupertino.dart';

import '../screen/todotask.dart';

class TaskProvider with ChangeNotifier{
  final nameController=TextEditingController();
  final emailController=TextEditingController();
  List<User> users=[];

  void delete(int index){
   users.removeAt(index);
   notifyListeners();
   }

  void addTask(BuildContext context){
    if(nameController.text.isNotEmpty && emailController.text.isNotEmpty){
      users.add(User(name: nameController.text, email: emailController.text));
      nameController.clear();
      emailController.clear();
      Navigator.pop(context);
      notifyListeners();
    }
  }
}
class User{
  String name;
  String email;
  User({required this.name,required this.email});
}