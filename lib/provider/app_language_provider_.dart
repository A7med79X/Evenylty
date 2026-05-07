import 'package:flutter/material.dart';

class AppLanguageProvider extends ChangeNotifier{
  //todo : data
  String appLanguage = 'en';
  void ChangeLanguage(String newLanguage){
    if(appLanguage == newLanguage){
      return ;

    }
    appLanguage = newLanguage;
    notifyListeners();
  }
}