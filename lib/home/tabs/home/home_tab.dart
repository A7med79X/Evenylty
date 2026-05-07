import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/firebase_utils.dart';
import 'package:evently/home/tabs/home/widget/event_item.dart';
import 'package:evently/home/tabs/home/widget/tab_widget.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provider/app_language_provider_.dart';
import 'package:evently/provider/app_theme_provider.dart';
import 'package:evently/provider/event_list.dart';
import 'package:evently/utils/app-roudes.dart';
import 'package:evently/utils/app_colors.dart';
import 'package:evently/utils/app_styles.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../model/event.dart';
import '../../../provider/user_provider.dart';

class HomeTab extends StatefulWidget {

   HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {


  int selectedIndex = 0;
  late EventList eventListProvider ;
  late UserProvider userProvider ;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_ ){
      eventListProvider.getAllEventsFromFireStore(userProvider.currentUser!.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var languageProvider = Provider.of<AppLanguageProvider>(context);
     eventListProvider =Provider.of<EventList>(context);
     userProvider = Provider.of<UserProvider>(context);
     eventListProvider.getEventsNameList(context);
    return Scaffold(
      appBar: AppBar(
       backgroundColor:
       themeProvider.isDarkMode()?AppColors.transparentColor : AppColors.mainkColor,
        title: Column(
          spacing: height*0.01,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppLocalizations.of(context)!.welcome_back ,
              style: AppStyles.regular14WitheDarkColor,),
            Text(userProvider.currentUser!.name , style: AppStyles.medium20White,),
          ],
        ),
        actions: [
          Icon(themeProvider.isDarkMode()?Icons.dark_mode_outlined:
          Icons.light_mode_outlined,
            color: themeProvider.isDarkMode()?AppColors.mainDarkColor:AppColors.whiteColor,),
          Container(
            margin: EdgeInsets.symmetric(horizontal: width*0.02),
            padding: EdgeInsets.symmetric(horizontal: width*0.01 , vertical: height*0.005),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: themeProvider.isDarkMode()?AppColors.mainDarkColor : AppColors.transparentColor,
              border: Border.all(
                color: themeProvider.isDarkMode()?AppColors.transparentColor : AppColors.whiteColor,
                width: 2,
              )
            ),
            child: Text(languageProvider.appLanguage.toUpperCase() , style: AppStyles.semi14White,),
          )
        ],
      ),
      body: Column(
        children: [
          Container(
          height: height*0.10,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(35) ,
                bottomRight:Radius.circular(35) ,
              ),
              color: themeProvider.isDarkMode()?
              AppColors.transparentColor: AppColors.mainkColor
            ),
            child: DefaultTabController(
                length: eventListProvider.eventNameList.length,
                child: TabBar(
                  isScrollable: true,
                    dividerColor: AppColors.transparentColor,
                    indicatorColor: AppColors.transparentColor,
                    onTap: (index){
                    eventListProvider.changeSelectedIndex(index, userProvider.currentUser!.id);
                    },
                    labelPadding: EdgeInsets.symmetric(horizontal: width*0.02
                    ),
                    tabAlignment: TabAlignment.start,
                    tabs:
                  eventListProvider.eventNameList.map((eventsName){
                    return TabWidget(
                        isSelected: eventListProvider.selectedIndex ==
                            eventListProvider.eventNameList.indexOf(eventsName),
                        unSelectedTextStyle: themeProvider.isDarkMode()?
                        AppStyles.medium16White : AppStyles.medium16White,
                        selectedTextStyle: AppStyles.medium16Black,
                        selectedColor: themeProvider.isDarkMode()?
                        AppColors.mainDarkColor :
                        AppColors.whiteColor,
                        unSelectedColor: AppColors.transparentColor,
                        unSelectedBorderColor: themeProvider.isDarkMode() ?
                        AppColors.mainDarkColor :
                        AppColors.whiteColor,
                        eventName: eventsName);
                  }).toList()

                )
            ),
        ),
          Expanded(
              child: eventListProvider.filterList.isEmpty ? Center(
                child: Text(
                  AppLocalizations.of(context)!.no_events_found ,
                  style: Theme.of(context).textTheme.bodyMedium,),)
              :
              ListView.separated(
              itemBuilder: (context, index) {
                return EventItem(event: eventListProvider.filterList[index],);
              },
              separatorBuilder: (context, index) {
                return SizedBox(height: height*0.02,);
              },
              itemCount: eventListProvider.filterList.length
              ))
        ],
      ),
    );
  }

}
