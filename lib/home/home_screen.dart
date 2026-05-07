
import 'package:evently/home/tabs/favorite/favorite_tab.dart';
import 'package:evently/home/tabs/home/home_tab.dart';
import 'package:evently/home/tabs/profile/profile_tab.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/utils/app-roudes.dart';
import 'package:evently/utils/app_colors.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Widget> tabsList = [
    HomeTab(),
   // MapTab(),
   // AddTab(),
    FavoriteTab(),
    ProfileTab(),

  ];
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar:
      BottomNavigationBar(
          currentIndex: selectedIndex ,
          onTap: (index){
            selectedIndex = index ;
            setState(() {

            });
          },
          items: [
            builtBottomNavBarItem(
              index: 0,
              unSelectedIcon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: AppLocalizations.of(context)!.home,),
            builtBottomNavBarItem(
              index: 1,
              unSelectedIcon: Icon(Icons.favorite_border_outlined),
              selectedIcon: Icon(Icons.favorite),
              label: AppLocalizations.of(context)!.favorite,),
            builtBottomNavBarItem(
              index: 2,
              unSelectedIcon: Icon(Icons.person_2_outlined),
              selectedIcon: Icon(Icons.person),
              label: AppLocalizations.of(context)!.profile,),

          ]
      ),
      body: tabsList[selectedIndex],
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            //todo : navigate to add event screen
            Navigator.of(context).pushNamed(AppRoudes.addEventRouteName);
          },
        child: Icon(Icons.add, size: 30, color: AppColors.whiteColor,),
          ),
    );
  }

  BottomNavigationBarItem builtBottomNavBarItem ({required Widget selectedIcon ,
    required Widget unSelectedIcon ,
    required String label , required int index
  }){
    return BottomNavigationBarItem(
        icon:selectedIndex == index ?
        selectedIcon : unSelectedIcon,
        label: label,
    );
  }
}