import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/firebase_utils.dart';
import 'package:evently/home/add_event/event_date.dart';
import 'package:evently/home/tabs/home/widget/tab_widget.dart';
import 'package:evently/home/widget/custom_text_field.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/model/event.dart';
import 'package:evently/provider/app_language_provider_.dart';
import 'package:evently/provider/app_theme_provider.dart';
import 'package:evently/provider/event_list.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:evently/utils/app_assets.dart';
import 'package:evently/utils/app_colors.dart';
import 'package:evently/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../utils/tost.dart';

class AddEvent extends StatefulWidget {
  const AddEvent({super.key});

  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends State<AddEvent> {
  List<String> eventNamesList = [];

  int selectedIndex = 0;

  List<String> eventImagesLightList = [
    AppAssets.sport,
    AppAssets.birthday,
    AppAssets.meeting,
    AppAssets.meeting,
    AppAssets.sport,
    AppAssets.book,
    AppAssets.exhibition,
    AppAssets.book,
    AppAssets.meeting,
  ];

  List<String> eventImagesDarkList = [
    AppAssets.sport2,
    AppAssets.birthday2,
    AppAssets.meeting2,
    AppAssets.meeting2,
    AppAssets.sport2,
    AppAssets.book2,
    AppAssets.exhibition2,
    AppAssets.book2,
    AppAssets.meeting2,
  ];




  final formkey = GlobalKey<FormState>();




  String selectedEventImage = "";
  String selectedEventName = "";
  String title = '';
  String description = '';
  DateTime? selectedDate ;
  String formtDate = '';
  TimeOfDay ? selectedTime ;
  String formatTime = '';
  late EventList eventListProvider ;





  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
     eventListProvider =Provider.of<EventList>(context);



    var themeProvider = Provider.of<AppThemeProvider>(context);
    Provider.of<AppLanguageProvider>(context);



    eventNamesList = [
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

    selectedEventName = eventNamesList[selectedIndex];

    selectedEventImage = themeProvider.isDarkMode()
        ? eventImagesDarkList[selectedIndex]
        : eventImagesLightList[selectedIndex];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.03,
            vertical: height * 0.00,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: formkey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: height * 0.01),

                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: Theme.of(context).dividerColor,
                            width: 2,
                          ),
                        ),
                        child: IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(
                            Icons.arrow_back_ios_new_outlined,
                            color: themeProvider.isDarkMode()
                                ? AppColors.whiteColor
                                : AppColors.mainkColor,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          AppLocalizations.of(context)!.add_event,
                          textAlign: TextAlign.center,
                          style:
                          Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: height * 0.08),


                  Container(                                       /// Image
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Theme.of(context).dividerColor,
                        width: 2,
                      ),
                    ),
                    child: Image.asset(selectedEventImage),
                  ),

                  SizedBox(height: height * 0.02),


                  SizedBox(                                        /// Tabs
                    height: height * 0.04,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: eventNamesList.length,
                      separatorBuilder: (context, index) {
                        return SizedBox(width: width * 0.02);
                      },
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                          child: TabWidget(
                            isSelected: selectedIndex == index,
                            selectedColor:
                            Theme.of(context).primaryColor,
                            unSelectedColor:
                            themeProvider.isDarkMode()
                                ? AppColors.transparentColor
                                : AppColors.whiteColor,
                            unSelectedBorderColor:
                            Theme.of(context).dividerColor,
                            eventName: eventNamesList[index],
                            selectedTextStyle:
                            AppStyles.medium16White,
                            unSelectedTextStyle: Theme.of(context)
                                .textTheme
                                .headlineSmall!,
                          ),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: height * 0.02),




                  Text(
                    AppLocalizations.of(context)!.title,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),

                  CustomTextField(
                    filled:
                    themeProvider.isDarkMode() ? false : true,
                    fillColor: AppColors.whiteColor,
                    borderColor: Theme.of(context).dividerColor,
                    hintStyle:
                    Theme.of(context).textTheme.headlineMedium,
                    hintText:
                    AppLocalizations.of(context)!.event_title,
                    onchanged: (text) {
                      title = text;
                    },
                    validator: (text) {
                      if (text == null || text.trim().isEmpty) {
                        return 'please enter event title';
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: height * 0.02),




                  Text(
                    AppLocalizations.of(context)!.description,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),

                  CustomTextField(
                    filled:
                    themeProvider.isDarkMode() ? false : true,
                    fillColor: AppColors.whiteColor,
                    borderColor: Theme.of(context).dividerColor,
                    hintStyle:
                    Theme.of(context).textTheme.headlineMedium,
                    hintText: AppLocalizations.of(context)!.event_description,
                    maxLines: 4,
                    onchanged: (text) {
                      description = text;
                    },
                    validator: (text) {
                      if (text == null || text.trim().isEmpty) {
                        return 'please enter event description';
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: height * 0.02),

                  EventDate(
                    iconDate: Icon(
                      Icons.date_range_outlined,
                      color: Theme.of(context).dividerColor,
                      size: 25,
                    ),
                    eventDate:
                    AppLocalizations.of(context)!.event_date,
                    onChooseDate: chooseDate,
                    chooseDate: selectedDate == null ?
                    AppLocalizations.of(context)!.choose_date : formtDate

                  ),

                  SizedBox(height: height * 0.02),



                  EventDate(
                    iconDate: Icon(
                      Icons.timer_rounded,
                      color: Theme.of(context).dividerColor,
                      size: 25,
                    ),
                    eventDate:
                    AppLocalizations.of(context)!.event_time,
                    onChooseDate: chooseTime,
                    chooseDate: selectedTime == null ?
                    AppLocalizations.of(context)!.choose_time : formatTime                  ),
                  SizedBox(height: height * 0.03),


                  ElevatedButton(
                    onPressed: addEvent,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.mainkColor, // غير اللون هنا
                      minimumSize: Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      AppLocalizations.of(context)!.add_event,
                      style: Theme.of(context).textTheme.bodyLarge
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void chooseDate()async {
    var chooseDate = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(Duration(days: 365)),
    );
    selectedDate = chooseDate ;
    if(selectedDate != null){
      formtDate = DateFormat('MMM d,yyyy').format(selectedDate!);
    }
    setState(() {

    });
  }

  void chooseTime()async {
    var chooseTime = await showTimePicker(context: context,
        initialTime: TimeOfDay.now()
    );
    selectedTime = chooseTime;
    if(selectedTime != null){
      formatTime = selectedTime!.format(context);
    }
    setState(() {


    });
  }

  void addEvent() {
    if (formkey.currentState?.validate() == true) {
      Event event =Event(
          eventTitle: title,
          eventNames: selectedEventName,
          eventDescription: description,
          eventImage: selectedEventImage,
          eventDate: selectedDate!,
          eventTime: formatTime
      );
      var userProvider = Provider.of(context)<UserProvider>(context , listen: false);
      FirebaseUtils.addEventsToFireStore(event , userProvider.currentUser!.id)
      .then((value){
        Tost.toastMessage(message: 'Event added Successfully',
          backgroundColor: AppColors.mainkColor,
          textColor: AppColors.whiteColor,
        );

        eventListProvider.getAllEventsFromFireStore(userProvider.currentUser!.id);
        Navigator.pop(context);
      },);
        //   .timeout(Duration(seconds: 1) ,
        //   onTimeout: (){
        //     Tost.toastMessage(message: 'Event added Successfully',
        //       backgroundColor: AppColors.mainkColor,
        //       textColor: AppColors.whiteColor,
        //     );
        // eventListProvider.getAllEventsFromFireStore();
        // Navigator.pop(context);
      //});
    }
  }
}