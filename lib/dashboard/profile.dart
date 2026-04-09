import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/widgets.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:medical_report/model/singleton.dart';
import 'package:medical_report/screens/login.dart';
import 'package:medical_report/screens/prescription.dart';
import 'package:medical_report/screens/selection.dart';
import 'package:medical_report/utils/route.dart';
import 'package:medical_report/utils/textstyle.dart';
import 'package:medical_report/widgets/customappbar.dart';

import 'package:shared_preferences/shared_preferences.dart';

class Profile extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _MyProfile();
  }
}

class _MyProfile extends State<Profile> {
  var width, height;
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Scaffold(
      appBar: RegistrationAppBar(
        context: context,
         notification: false,
        height: height * .1,
        title: "Profile",
        pop: false,
      ),
      body: Container(
          width: width,
          // height: height,
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: height * .02,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: width * .4,
                      height: height * .14,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                              image: AssetImage("images/doctor1.jpeg"),
                              fit: BoxFit.fill)),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "${User.userData.userResult.name}",
                      maxLines: 1,
                      textAlign: TextAlign.center,
                      style: headingStyle.copyWith(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: height * .01,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Card(
                      elevation: 4,
                      color: Colors.white,
                      child: Container(
                        width: width * .9,
                        padding: EdgeInsets.all(width * .03),
                        child: Column(
                          children: [
                            Row(
                              children: [items(Icons.home, "Home", 1)],
                            ),
                            Row(
                              children: [items(Icons.favorite, "Favourite", 3)],
                            ),
                          ],
                        ),
                        // height: height*.,
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: height * .02,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Card(
                      elevation: 4,
                      color: Colors.white,
                      child: Container(
                        width: width * .9,
                        padding: EdgeInsets.all(width * .03),
                        child: Column(
                          children: [
                            Row(
                              children: [items(Icons.info, "About Us", 5)],
                            ),
                            Row(
                              children: [items(Icons.mail, "Support", 6)],
                            ),
                            Row(
                              children: [
                                items(Icons.person_search, "Prescription", 7)
                              ],
                            ),
                          ],
                        ),
                        // height: height*.,
                      ),
                    )
                  ],
                ),
                Card(
                    elevation: 4,
                    color: Colors.white,
                    child: GestureDetector(
                      onTap: () async {
                        SharedPreferences prefs =
                            await SharedPreferences.getInstance();
                        prefs.clear();
                        AppRoutes.makeFirst(context, LoginScreen());
                      },
                      child: Container(
                        width: width * .9,
                        padding: EdgeInsets.all(width * .03),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Icon(
                                  FontAwesomeIcons.powerOff,
                                  color: Colors.red,
                                ),
                                SizedBox(
                                  width: width * .04,
                                ),
                                Text(
                                  "Log Out",
                                  style: headingStyle.copyWith(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ))
              ],
            ),
          )),
    );
  }

  Widget items(icon, text, id) {
    return GestureDetector(
      onTap: () {
        if (id == 7) {
          AppRoutes.push(context, PrescriptionScreen());
        }
      },
      child: Container(
        margin: EdgeInsets.only(bottom: height * .02),
        width: width * .83,
        height: height * .05,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * .02),
          color: Colors.grey[200],
        ),
        padding: EdgeInsets.all(width * .02),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  color: Colors.black,
                ),
                SizedBox(
                  width: width * .04,
                ),
                Text(
                  "$text",
                  style: headingStyle.copyWith(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Icon(
              Icons.arrow_forward,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
