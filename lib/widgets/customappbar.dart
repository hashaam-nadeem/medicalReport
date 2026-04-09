import 'package:flutter/material.dart';
import 'package:medical_report/screens/notifications.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/route.dart';
import 'package:medical_report/utils/textstyle.dart';


class RegistrationAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  String title;
  bool notification=false;
  BuildContext context;
  double height;
  bool pop;
  bool languagePage;
  RegistrationAppBar(
      {@required this.title,
      @required this.context,
      @required this.notification,
      this.languagePage,
      this.pop,
      this.height});
      var width,heights;
  @override
  Widget build(BuildContext context) {
 width = MediaQuery.of(context).size.width;
    heights = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Card(
      elevation: 3,
          child: Container(
            padding: EdgeInsets.only(top: 30, left: 16, right: 16),
            width: MediaQuery.of(context).size.width,
            height: height,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft:Radius.circular(width*.06),bottomRight: Radius.circular(width*.06)
              ),
            color: Colors.white
            ),
            child: Column(
              //  mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: height * .18,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    pop == true
                        ? GestureDetector(
                            onTap: () {
                              AppRoutes.pop(context);
                            },
                            child: Icon(
                              Icons.arrow_back_ios,
                              color: mainColor,
                            ))
                        : Container(
                            width: height * .08,
                          ),
                    Text(
                      "$title",
                      style: headingStyle.copyWith(
                        fontWeight: FontWeight.bold,
                          fontSize: height * .2, ),
                    ),
                    notification==true?
                    Container()
                    :
                 GestureDetector(
                   onTap: ()
                   {
                     AppRoutes.push(context, NotificationScreen());
                   },
                   child: Icon(Icons.notifications,
                   color: mainColor,),
                 ),
                  ],
                ),
              ],
            ),
          ),
    );
  }
  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(height);
}
