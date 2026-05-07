import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/utils/app_colors.dart';
import 'package:evently/utils/tost.dart';
import 'package:flutter/material.dart';

import '../firebase_utils.dart';
import '../l10n/app_localizations.dart';
import '../model/event.dart';

class EventList extends ChangeNotifier {
  List<Event> eventList = [];
  List<Event> filterList = [];
  int selectedIndex = 0;
  List<String> eventNameList =[];
  List<Event> favoriteEventsList = [];

  List<String>getEventsNameList (BuildContext context){
    return eventNameList = [
      AppLocalizations.of(context)!.all,
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.birthday,
      AppLocalizations.of(context)!.meeting,
      AppLocalizations.of(context)!.gaming,
      AppLocalizations.of(context)!.work_shop,
      AppLocalizations.of(context)!.book_club,
      AppLocalizations.of(context)!.exhibition,
      AppLocalizations.of(context)!.holiday,
      AppLocalizations.of(context)!.eating,
    ];
  }

  void getAllEventsFromFireStore(String uId) async{
    QuerySnapshot<Event> querySnapshot=await FirebaseUtils.getEventsCollection(uId).get();
    eventList = querySnapshot.docs.map((doc){
      return doc.data();
    }).toList() ;
    filterList = eventList ;
    filterList.sort((event , event2){
     return event.eventDate.compareTo(event2.eventDate);
    });
  notifyListeners();
  }


  void getFilterEventsFromFireStore(String uId) async{
    QuerySnapshot<Event> querySnapshot=await FirebaseUtils.getEventsCollection(uId).get();
    eventList = querySnapshot.docs.map((doc){
      return doc.data();
    }).toList() ;
   filterList = eventList.where((event){
      return event.eventNames ==[selectedIndex];
    }).toList();
    filterList.sort((event , event2){
      return event.eventDate.compareTo(event2.eventDate);
    });
    notifyListeners();
  }
  void changIndex(int  newIndex , String uId){
    selectedIndex = newIndex ;
    if(selectedIndex == 0){
      getAllEventsFromFireStore(uId);
    } else{
      getFilterEventsFromFireStore(uId);
    }

  }

  void updateIsFavorite(Event event , String uId){
    FirebaseUtils.getEventsCollection(uId).doc(event.id).
    update({'is_Favorite' : !event.isFavorite})
    .then((value){
      Tost.toastMessage(message: "Event Update Successfully",
        backgroundColor: AppColors.mainkColor,
        textColor: AppColors.whiteColor,
      );
      selectedIndex == 0 ? getAllEventsFromFireStore(uId):
      getFilterEventsFromFireStore(uId);
      getFavoriteEvents(uId);
    },);
    //     .
    // timeout(Duration(milliseconds: 500),
    //     onTimeout: (){
    //   Tost.toastMessage(message: "Event Update Successfully",
    //       backgroundColor: AppColors.mainkColor,
    //       textColor: AppColors.whiteColor,
    //   );
    //   selectedIndex == 0 ? getAllEventsFromFireStore():
    //   getFilterEventsFromFireStore();
    //   getFavoriteEvents();
    // });

  }



  void changeSelectedIndex(int newSelectedIndex , String uId){
    selectedIndex = newSelectedIndex ;
    selectedIndex == 0 ? getAllEventsFromFireStore(uId):getFilterEventsFromFireStore(uId);
  }


  void getFavoriteEvents(String uId)async{
    var querySnapShot = await
    FirebaseUtils.getEventsCollection(uId).orderBy('event date').
    where('is_Favorite' ,
        isEqualTo: true).get();
    favoriteEventsList =querySnapShot.docs.map((doc){
      return doc.data();
    }).toList();
    notifyListeners();
  }
 // Future<void> updateEventData(Event event , String uId)async{
 //    try{
 //      await FirebaseUtils.getEventsCollection().doc(event.id).update({
 //        'eventTitle':event.eventTitle,
 //        'eventDescription':event.eventDescription,
 //        'eventDate':event.eventDate,
 //        'eventTime':event.eventTime,
 //        'eventNames':event.eventNames,
 //        'eventImage':event.eventImage,
 //      });
 //    }
 //  }
}