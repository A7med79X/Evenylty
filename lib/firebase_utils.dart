import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/model/event.dart';
import 'package:evently/model/my_users.dart';

class FirebaseUtils {

  static CollectionReference<Event> getEventsCollection( String uId){
   return getUserCollection().doc(uId)
       .collection(Event.collectionName).
    withConverter<Event>(
      fromFirestore: (snapshot, options) => Event.fromFireStore(snapshot.data()!),
      toFirestore: (event, options) => event.toFireStore(),
    );
  }


  static CollectionReference<MyUsers> getUserCollection(){
    return FirebaseFirestore.instance.collection(MyUsers.collectionName).
    withConverter(
        fromFirestore: (snapshot, options) => MyUsers.fromFireStore(snapshot.data()!),
        toFirestore: (user, options) => user.toFireStore() ,
    );
  }



  static Future<void> addUserToFireStore(MyUsers myUser){
    return getUserCollection().doc(myUser.id).set(myUser);
  }


  static Future<MyUsers?> readUserFromFireStore(String uId)async{
    var querySnapshot= await getUserCollection().doc().get();
    return querySnapshot.data();
  }

  static Future<void> addEventsToFireStore (Event event , String uId){
    CollectionReference<Event> collectionRef = getEventsCollection(uId);
    DocumentReference<Event> decRef = collectionRef.doc();
    event.id = decRef.id ;
    return decRef.set(event);
  }

}
/// firebase = json , map
/// json > java script object notation
/// {} , []
/// ---------------------------------------------
/// firebase > json
/// developer > Object
/// ---------------------------------------------
/// json > Object
/// Object > json