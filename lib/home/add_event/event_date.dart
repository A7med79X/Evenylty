import 'package:flutter/material.dart';

class EventDate extends StatelessWidget {
  Widget iconDate ;
  String eventDate ;
  VoidCallback onChooseDate ;
  String chooseDate ;
   EventDate({super.key ,
     required this.iconDate ,
     required this.eventDate ,
     required this.onChooseDate ,
     required this.chooseDate});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Row(
      children: [
        iconDate ,
        Text(eventDate , style: Theme.of(context).textTheme.headlineSmall,),
        Spacer(),
        TextButton(
            onPressed: onChooseDate,
            child: Text(chooseDate ,
                style: Theme.of(context).textTheme.titleLarge),
        )
      ],
    );
  }
}
