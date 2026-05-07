import 'package:evently/utils/app_colors.dart';
import 'package:flutter/material.dart';

class DialogUtils {
 static void showLoding({required BuildContext context , required String message}){

   showDialog(
     barrierDismissible: false,
       context: context,
       builder: (context){
         return AlertDialog(
           content: Row(
             spacing: 20,
             children: [
               CircularProgressIndicator(color: AppColors.mainkColor,),
               Text(message,style: Theme.of(context).textTheme.labelMedium,),
             ],
           ),
         );
       }
   );
 }
 static void hideLoading ({required BuildContext context}){
   Navigator.pop(context);
 }


 static void showMessage ({
   required BuildContext context ,
   required String message ,
   String? title = '' ,
   String? posActionName ,
   VoidCallback?posAction ,
   String? negActionName ,
   VoidCallback? negAction ,


 }){



   List<Widget> actions = [];
   if(posActionName !=null){
     actions.add(TextButton(onPressed: (){
       Navigator.pop(context);
       posAction?.call();
     },
         child: Text(posActionName ,
           style: Theme.of(context).textTheme.labelMedium, )));
   }

   if(negActionName !=null){
     actions.add(TextButton(onPressed: (){
       Navigator.pop(context);
       negAction?.call();
     },
         child: Text(negActionName ,
           style: Theme.of(context).textTheme.labelMedium, )));


   }

   showDialog(
       context: context,
       builder: (context) => AlertDialog(
         content: Text(message ,
           style: Theme.of(context).textTheme.labelMedium,),
           title: Text(title! ,
           style: Theme.of(context).textTheme.labelMedium,),
         actions: actions,
       ),
   );
 }
}
