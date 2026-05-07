import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class Tost {
  static Future<bool?> toastMessage({
  required String message  ,
    required Color backgroundColor ,
    required Color textColor ,
})
{
    return Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM_LEFT,
        timeInSecForIosWeb: 2,
        backgroundColor: backgroundColor,
        textColor: textColor ,
        fontSize: 20
    );
  }
}