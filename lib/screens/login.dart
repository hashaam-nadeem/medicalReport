import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medical_report/API/basehelper.dart';
import 'package:medical_report/dashboard/mainscreen.dart';
import 'package:medical_report/dashboard/homepage.dart';
import 'package:medical_report/model/singleton.dart';
import 'package:medical_report/model/userdetailmodel.dart';
import 'package:medical_report/screens/otp.dart';
import 'package:medical_report/screens/sendotp.dart';
import 'package:medical_report/screens/signup.dart';
import 'package:medical_report/screens/webrtcscreen.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/const.dart';
import 'package:medical_report/utils/custombutton.dart';
import 'package:medical_report/utils/customtextfield.dart';
import 'package:medical_report/utils/route.dart';
import 'package:medical_report/utils/textstyle.dart';

import 'forgotpassword.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _languageScreen();
  }
}

class _languageScreen extends State<LoginScreen> {
  var width, height;
  bool isNumber = false;
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: mainColor,
      body: Container(
        width: width,
        height: height,
        child: Stack(
          children: [
           
                 Align(
               alignment: Alignment.topCenter,
               child:  Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                 Image.asset("images/mainbanner.jpeg",
                 width: width,
                 fit: BoxFit.fill,
                 height:height*.2)
                ],
              ),
             ),
      
         Align(
         alignment: Alignment.bottomCenter,
         child:     Container(
                    width: width,
                    height: height * .85,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topRight:Radius.circular(width * .15),
                          topLeft: Radius.circular(width * .15)
                        ),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey,
                              blurRadius: 0.5,
                              spreadRadius: 0.5)
                        ],
                        color: Colors.white),
                    padding: EdgeInsets.all(width * .03),
                    child: Column(
                      // mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset("images/logos.jpeg",
                            width: width*.5,
                            height: height*.08,
                            fit: BoxFit.fill,
                            )
                          ],
                        ),
                        SizedBox(
                          height: height*.15,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomTextField(
                              controller: email,
                              pass: false,
                              width: width * .7,
                              number: true,
                              keyboardTypenumeric: false,
                              title: "Email",
                              height: height * 08,
                            ),
                          ],
                        ),
                        SizedBox(
                          height: height * .03,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomTextField(
                              controller: password,
                              pass: true,
                              width: width * .7,
                              title: "password",
                              number: false,
                              keyboardTypenumeric: false,
                              height: height * 08,
                            ),
                          ],
                        ),
                        SizedBox(
                          height: height * .03,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              // onTap: ()
                              // {
                              //   AppRoutes.push(context, webRtcScreen());
                              // },
                              onTap: () {
                                if (email.text.isEmpty ||
                password.text.isEmpty) {
                                  showAlertDialog(
                  context, "please enter required fields!");
                                } else {
                                  BaseHelper()
                  .login(email.text, password.text, context)
                  .then((value) {
                print("login result: $value");
                if (value['error'] == true) {
                  showAlertDialog(
                      context, "${value['message']}");
                } else {
                  UserDataModel userDataModel =
                      UserDataModel();
                  setState(() {
                    userDataModel = UserDataModel.fromJson(
                        value['data']);
                    User.userData.userResult =
                        userDataModel.result;
                    User.userData.token =
                        User.userData.userResult.token;
                  });
                  setsharedpreferencedata(
                      "${User.userData.token}");
                  AppRoutes.makeFirst(
                      context, MainScreen());
                }
                                  });
                                  // AppRoutes.push(context, MainScreen());
                                }

                                // AppRoutes.push(context, OtpScreen());
                              },
                      
                              child: CustomButton(
                                width: width * .5,
                                height: height * .06,
                                color: mainColor,
                                title: "SIGN IN",
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: height * .03,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                AppRoutes.push(
                context,
                ForgotPassword(
                    // screen: 1,
                    ));
                              },
                              child: Text(
                                "Forgot Password?",
                                style: headingStyle.copyWith(
                fontSize: height * .02),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: height * .03,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                AppRoutes.push(
                context,
                SendOtp(
                    // screen: 0,
                    ));
                              },
                              child: Text(
                                "Do not have an Account? SIGN UP",
                                style: headingStyle.copyWith(
                color: mainColor,
                fontSize: 16,
                fontWeight: FontWeight.normal),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
            
         ),   
          ]
        ),
      ),
    );
  }
}
