class Event { //todo : data class
  static const collectionName ='Events' ;
  /// attributes
  String id ;
  String eventImage ;
  String eventNames ;
  String eventTitle ;
  String eventDescription ;
  DateTime eventDate ;
  String eventTime ;
  bool isFavorite ;

  /// Constructor
  Event({
    this.id ='',
    required this.eventTitle ,
    required this.eventNames ,
    required this.eventDescription ,
    required this.eventImage ,
    required this.eventDate ,
    required this.eventTime ,
    this.isFavorite = false
});
  Event.fromFireStore(Map<String , dynamic>data):this(
    id:data['id'] ,
    eventTitle:data['even_title'] ,
    eventDescription:data['event_Description'] ,
    eventNames:data['event_Names'] ,
    eventImage: data['event_Image'] ,
    eventDate: DateTime.fromMillisecondsSinceEpoch(data['event_Date']),
    eventTime: data['event_Time'] ,
    isFavorite:data['is_Favorite'] ,
  );

  Map<String , dynamic> toFireStore(){
    return{
      'id' : id,
      'even_title' : eventTitle,
      'event_Description' : eventDescription,
      'event_Names' : eventNames,
      'event_Image' : eventImage,
      'event_Date' : eventDate.millisecondsSinceEpoch,
      'event_Time' : eventTime,
      'is_Favorite' : isFavorite,
    };
  }
}