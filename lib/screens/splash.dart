import 'dart:async';

import 'package:flutter/material.dart';
import 'package:medical_report/API/basehelper.dart';
import 'package:medical_report/API/databasehelper.dart';
import 'package:medical_report/dashboard/mainscreen.dart';
import 'package:medical_report/model/singleton.dart';
import 'package:medical_report/model/userdetailmodel.dart';
import 'package:medical_report/screens/login.dart';
import 'package:medical_report/screens/selection.dart';
import 'package:medical_report/utils/const.dart';
import 'package:medical_report/utils/route.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'introscreen.dart';

class Splash extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _splash();
  }
}

class _splash extends State<Splash> with SingleTickerProviderStateMixin {
  AnimationController _animationController;
  Animation curveAnimation;
  startTime() async {
    var duration = new Duration(seconds: 2);
    return Timer(duration, navigationpage);
  }

  void navigationpage() {
    AppRoutes.replace(context, LoginScreen());
  }

  _splashdelay() async {
    _animationController =
        AnimationController(duration: Duration(seconds: 2), vsync: this);
    curveAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticInOut,
    );
    _animationController.addListener(() {
      if (_animationController.isCompleted) {
        _animationController.dispose();
        // APIHelper().getVersion(context);
        // Future.delayed(Duration(seconds: 0), () async {
        //   getsharedprefdata();
        // });
        getsharedprefdata();
        // getsharedprefdata();
        // startTime();
      }
    });
    _animationController.forward();
  }

  getsharedprefdata() async {
    var token;
    await SharedPreferences.getInstance().then((onValue) {
      setState(() {
        token = (onValue.getString("token") ?? '');
        User.userData.token = token;

        // User.userData.lang = (onValue.getString("language") ?? '');
      });
      if (User.userData.token == null) {
        startTime();
      } else {
        getProfile();
      }
    });
  }

  getProfile() {
    BaseHelper().getProfile(context).then((value) {
      print("user profile result: $value");
      if (value['error'] == true || value == null) {
        // showAlertDialog(
        //     context, "${value['message']}");
        // AppRoutes.makeFirst(context, IntroScreen());
      } else {
        UserDataModel userDataModel = UserDataModel();
        setState(() {
          userDataModel = UserDataModel.fromJson(value['data']);
          User.userData.userResult = userDataModel.result;
          // User.userData.token = User.userData.userResult.token;
        });
        // setsharedpreferencedata("${User.userData.token}");
        AppRoutes.makeFirst(context, MainScreen());
        //  AppRoutes.makeFirst(context, IntroScreen());
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _splashdelay();
    DataBaseHelper().getDatabase().then((value){
      print("Database: $value");
    });
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          PositionedTransition(
              rect: RelativeRectTween(
                      begin: RelativeRect.fromLTRB(0, 0, 0, 600),
                      end: RelativeRect.fromLTRB(0, 0, 0, 0))
                  .animate(curveAnimation),
              child: Container(
                margin: EdgeInsets.all(30),
                width: 100,
                height: 100,
                child: Image(
                  image: AssetImage('images/logos.jpeg'),
                  // color: mainColor,
                  height: MediaQuery.of(context).size.height / 6,
                ),
                // decoration:
                //     BoxDecoration(color: Colors.black12, shape: BoxShape.circle),
              )),
        ],
      ),
    );
  }
}
