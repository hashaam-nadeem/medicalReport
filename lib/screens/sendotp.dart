import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medical_report/API/basehelper.dart';
import 'package:medical_report/dashboard/mainscreen.dart';
import 'package:medical_report/dashboard/homepage.dart';
import 'package:medical_report/screens/otp.dart';
import 'package:medical_report/screens/signup.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/const.dart';
import 'package:medical_report/utils/custombutton.dart';
import 'package:medical_report/utils/customtextfield.dart';
import 'package:medical_report/utils/route.dart';
import 'package:medical_report/utils/textstyle.dart';

import 'forgotpassword.dart';

class SendOtp extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _languageScreen();
  }
}

class _languageScreen extends State<SendOtp> {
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
              alignment: Alignment.topLeft,
              child: Padding(
                padding: EdgeInsets.only(top:height*.04,left:width*.03),
                              child: GestureDetector(
                  onTap: ()
                  {
                    AppRoutes.pop(context);
                  },
                  child: Icon(Icons.arrow_back_ios,
                  size: height*.04,
                  color: Colors.white)
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child:        Container(
                  width: width,
                  height: height * .85,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft:Radius.circular(width*.15),
                        topRight: Radius.circular(width*.15),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey,
                          blurRadius: 0.5,
                          spreadRadius: 0.5
                        )
                      ],
                      color: Colors.white),
                  padding: EdgeInsets.all(width * .03),
                  child: Column(
                    // mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: height*.1,
                      ),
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
                          GestureDetector(
                            onTap: ()
                            {
                              if(email.text.isEmpty)
                              {
                                showAlertDialog(context, "please enter E-mail!");
                              }
                              else{
                              //   AppRoutes.push(context, OtpScreen(
                              //   otp: "otp",
                              // ));
                                 BaseHelper().sendOtp(email.text,context).then((value) {
                                   print("value: $value");
                                   if(value.toString().contains("The email has already been taken"))
                                   {
                                     showAlertDialog(context, "${value['email'].toString()}");
                                   }
                                  else if(value['error']==true){
                                     showAlertDialog(context, "${value['0']}");
                                   }
                                   else if(value.toString().contains("valid email address"))
                                   {
                                      showAlertDialog(context, "${value['email'].toString()}");
                                   }
                                   else{
                                       AppRoutes.push(context, OtpScreen(
                                         screen: 0,
                                email: "${email.text}",
                              ));
                                   }
                                   // AppRoutes.push(context, OtpScreen(
                              //   otp: "otp",
                              // ));
                                 })
                                 ;
                              }
                              // AppRoutes.push(context, MainScreen());
                             
                              // AppRoutes.push(context, OtpScreen(
                              //   otp: "otp",
                              // ));
                            },
                            child: CustomButton(
                              width: width * .5,
                              height: height * .06,
                              color: mainColor,
                              title: "Send",
                            ),
                          )
                        ],
                      ),
                      SizedBox(
                        height: height * .03,
                      ),
                    ],
                  ),
                )
         
            ),
          ],
        ),
      ),
    );
  }
}
