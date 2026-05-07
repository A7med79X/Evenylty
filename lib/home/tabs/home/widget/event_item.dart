import 'package:evently/model/event.dart';
import 'package:evently/provider/app_theme_provider.dart';
import 'package:evently/provider/event_list.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:evently/utils/app-roudes.dart';
import 'package:evently/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventItem extends StatelessWidget {
  final Event event;

  const EventItem({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    var themeProvider = Provider.of<AppThemeProvider>(context);
    var userProvider = Provider.of<UserProvider>(context);
    var eventListProvider = Provider.of<EventList>(context);

    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoudes.detailsScreen,
          arguments: event, // 🔥 مهم تبعت الداتا
        );
      },
      child: Container(
        height: height * 0.24,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage(event.eventImage),
          ),
          border: Border.all(
            color: Theme.of(context).dividerColor,
            width: 2,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(width * 0.03),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /// 📅 Date
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.04,
                  vertical: height * 0.01,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: themeProvider.isDarkMode()
                      ? AppColors.mainDarkColor
                      : AppColors.whiteColor,
                  border: Border.all(
                    color: themeProvider.isDarkMode()
                        ? AppColors.mainkColor
                        : AppColors.whiteColor,
                    width: 2,
                  ),
                ),
                child: Text(
                  DateFormat('d MMM').format(event.eventDate),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),

              /// 📝 Title + Favorite
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.04,
                  vertical: height * 0.01,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: themeProvider.isDarkMode()
                      ? AppColors.mainDarkColor
                      : AppColors.whiteColor,
                  border: Border.all(
                    color: themeProvider.isDarkMode()
                        ? AppColors.mainkColor
                        : AppColors.whiteColor,
                    width: 2,
                  ),
                ),
                child: Row(
                  children: [
                    /// 📝 Title (🔥 يمنع overflow)
                    Expanded(
                      child: Text(
                        event.eventTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),

                    /// ❤️ Favorite
                    IconButton(
                      onPressed: () {
                        eventListProvider.updateIsFavorite(
                          event,
                          userProvider.currentUser!.id,
                        );
                      },
                      icon: Icon(
                        event.isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border_outlined,
                        color: themeProvider.isDarkMode()
                            ? AppColors.mainDarkColor
                            : AppColors.mainkColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}