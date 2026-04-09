import 'package:ff_navigation_bar/ff_navigation_bar.dart';
import 'package:ff_navigation_bar/ff_navigation_bar_item.dart';
import 'package:ff_navigation_bar/ff_navigation_bar_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:medical_report/dashboard/appointment.dart';
import 'package:medical_report/dashboard/chat.dart';
import 'package:medical_report/dashboard/profile.dart';
import 'package:medical_report/dashboard/homepage.dart';
import 'package:medical_report/screens/favourite.dart';
import 'package:medical_report/screens/searchscreen.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:persistent_bottom_nav_bar/persistent-tab-view.dart';

class MainScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _dashboard();
  }
}

class _dashboard extends State<MainScreen> {
  PageController _controller = new PageController();
  var width, height;
  PersistentTabController persistantController;
  bool _hideNavBar;
  ScrollController controller = ScrollController();
  final GlobalKey<ScaffoldState> _scaffold = new GlobalKey<ScaffoldState>();
  int currentIndex = 1;
  final _pageOptions = [
    SearchScreen(),
    HomePage(),
     FavouriteScreen(),
    Appointments(),
   
    // Chat(),
    Profile()
    
  ];

  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    persistantController = PersistentTabController(initialIndex: 0);
    _hideNavBar = false;
  }
 @override
  Widget build(BuildContext context) {
    // TODO: implement build
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    return Scaffold(
     bottomNavigationBar: FFNavigationBar(
          theme: FFNavigationBarTheme(
              selectedItemBorderColor: Colors.transparent,
              barBackgroundColor: Colors.white,
              // selectedItemBorderColor: grey,
              selectedItemBackgroundColor: Colors.white,
              selectedItemIconColor: mainColor,
              selectedItemLabelColor: mainColor,
              unselectedItemIconColor: lightmainColor),
          selectedIndex: currentIndex,
          onSelectTab: (index) {
            setState(() {
                    currentIndex = index;
                  });
          },
          items: [
            FFNavigationBarItem(
              selectedBackgroundColor:lightmainColor.withOpacity(0.5),
              iconData: Icons.search,
              label: "Search",
            ),
            FFNavigationBarItem(
      selectedBackgroundColor:lightmainColor.withOpacity(0.5),
              iconData: Icons.home,
              label: 'Home',
            ),
            // FFNavigationBarItem(
            //   iconData: Icons.shopping_bag,
            //   label: 'Purchase',
            // ),
            FFNavigationBarItem(
              itemWidth: 100,
             selectedBackgroundColor:lightmainColor.withOpacity(0.5),
              iconData: Icons.favorite_rounded,
              label: 'WishList',
            ),
            FFNavigationBarItem(
                selectedBackgroundColor:lightmainColor.withOpacity(0.5),
              iconData: Icons.book_online,
              label: 'Appointment',
            ),
            FFNavigationBarItem(
               selectedBackgroundColor:lightmainColor.withOpacity(0.5),
              iconData: Icons.person_outline_rounded,
              label: 'Profile',
            ),
          ],
        ),     body: _pageOptions[currentIndex]);  
      // PersistentTabView(
      //   context,
      //   backgroundColor: Colors.white,
      //   items:navBarsItems(),
      //    screens: _buildScreens(),
      //   // screens: navBarsItems(),
        

      // ),
      
        // );
  }
  
}
