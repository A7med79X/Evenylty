import 'package:evently/model/my_users.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier{
  MyUsers? currentUser ;


  void updateUser(MyUsers newUser){
    currentUser = newUser ;
    notifyListeners();
  }
}