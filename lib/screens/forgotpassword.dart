import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medical_report/API/basehelper.dart';
import 'package:medical_report/screens/otp.dart';
import 'package:medical_report/screens/signup.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/const.dart';
import 'package:medical_report/utils/custombutton.dart';
import 'package:medical_report/utils/customtextfield.dart';
import 'package:medical_report/utils/route.dart';
import 'package:medical_report/utils/textstyle.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/style.dart';

class ForgotPassword extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _languageScreen();
  }
}

class _languageScreen extends State<ForgotPassword> {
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
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: height * .05,
              ),
              Row(
                children: [
                  SizedBox(
                    width: width * .03,
                  ),
                  GestureDetector(
                    onTap: () {
                      AppRoutes.pop(context);
                    },
                    child: Icon(
                      Icons.arrow_back_ios,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: height * .05,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Forgot Password!",
                    style: styleText.copyWith(
                        fontSize: height * .06, color: Colors.white),
                  )
                ],
              ),
              SizedBox(
                height: height * .06,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: width * .85,
                    height: height * .6,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(width * .03),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey,
                              blurRadius: 0.5,
                              spreadRadius: 0.5)
                        ],
                        color: lightmainColor),
                    padding: EdgeInsets.all(width * .03),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: height * .03,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomTextField(
                              controller: email,
                              pass: false,
                              width: width * .7,
                              title: "Email",
                              number: false,
                              keyboardTypenumeric: false,
                              height: height * 08,
                            ),
                          ],
                        ),
                        SizedBox(
                          height: height * .08,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (email.text.isEmpty) {
                                  showAlertDialog(
                                      context, "Please enter email!");
                                } else {
                                  BaseHelper()
                                      .sendForgotOtp(email.text, context)
                                      .then((value) {
                                    print(value);
                                    if (value['error'] == true) {
                                      showAlertDialog(
                                          context, "${value['message']}!");
                                    } else {
                                      AppRoutes.push(
                                          context,
                                          OtpScreen(
                                            screen: 1,
                                            email: email.text,
                                          ));
                                    }
                                  });
                                }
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
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
