
import 'package:evently/home/tabs/home/widget/event_item.dart';
import 'package:evently/home/widget/custom_text_field.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provider/app_language_provider_.dart';
import 'package:evently/provider/app_theme_provider.dart';
import 'package:evently/provider/event_list.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:evently/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoriteTab extends StatefulWidget {
  const FavoriteTab({super.key});

  @override
  State<FavoriteTab> createState() => _FavoriteTabState();
}

class _FavoriteTabState extends State<FavoriteTab> {

  late EventList eventListProvider ;
  late UserProvider userProvider ;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      eventListProvider.getFavoriteEvents(userProvider.currentUser!.id);
    });

  }
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    eventListProvider = Provider.of<EventList>(context);
    userProvider = Provider.of<UserProvider>(context);
    return Scaffold(
      body:
      Column(
        children: [
          Container(
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: width*0.02 ,),
            height: height*0.18,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(35) ,
                  bottomRight:Radius.circular(35) ,
                ),
                color: themeProvider.isDarkMode()?
                AppColors.transparentColor: AppColors.mainkColor
            ),
            child: CustomTextField(
              borderColor:Theme.of(context).dividerColor ,
              filled: themeProvider.isDarkMode() ? false : true,
              fillColor: AppColors.whiteColor,
              hintText: AppLocalizations.of(context)!.search_for_event,
              hintStyle: Theme.of(context).textTheme.headlineMedium,
              suffixIcon: Icon(Icons.search ,
                color: Theme.of(context).primaryColor,),
            ),
          ),
          Expanded(
              child: eventListProvider.favoriteEventsList.isEmpty ?
                  Center(child: Text(AppLocalizations.of(context)!.no_favorite_events_found ,
                    style: Theme.of(context).textTheme.labelMedium,),)
                  :
              ListView.separated(
                padding: EdgeInsets.only(top: themeProvider.isDarkMode()? 0 : height*0.02),
                  itemBuilder: (context, index) {
                    return EventItem(event: eventListProvider.favoriteEventsList[index]);
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: height*0.02,);
                  },
                  itemCount: eventListProvider.favoriteEventsList.length,
              ))
        ],
      ),
    );
  }
}
