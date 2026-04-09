import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medical_report/screens/setpassword.dart';
import 'package:medical_report/screens/signup.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/const.dart';
import 'package:medical_report/utils/custombutton.dart';
import 'package:medical_report/utils/customtextfield.dart';
import 'package:medical_report/utils/route.dart';
import 'package:medical_report/utils/textstyle.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/style.dart';

class OtpScreen extends StatefulWidget {
  var otp;
  var screen = 0;
  var email;
  OtpScreen({@required this.email, @required this.screen});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _languageScreen();
  }
}

class _languageScreen extends State<OtpScreen> {
  var width, height;
  bool isNumber = false;
  TextEditingController phone = TextEditingController();
  TextEditingController password = TextEditingController();
  var otp;
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    return Scaffold(
      // backgroundColor: mainColor,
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
             child:          Container(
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
                            spreadRadius: 0.5)
                      ],
                      color: Colors.white),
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
                      OTPTextField(
                        length: 6,
                        width: MediaQuery.of(context).size.width,
                        fieldWidth: width * .1,
                        style: TextStyle(fontSize: 17),
                        textFieldAlignment: MainAxisAlignment.spaceAround,
                        fieldStyle: FieldStyle.underline,
                        keyboardType: TextInputType.number,
                        onCompleted: (pin) {
                          setState(() {
                            otp = pin;
                          });
                          print("Completed: " + pin);
                        },
                      ),
                      SizedBox(
                        height: height * .08,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              print("otp length: ${otp.length},  $otp");
                              if (otp.length < 6) {
                                showAlertDialog(context,
                                    "please enter full otp thank you!");
                              } else {
                                print("email: ${widget.email}");
                                if (widget.screen == 0) {
                                  AppRoutes.push(
                                      context,
                                      SignupScreen(
                                        otp: otp,
                                        email: widget.email,
                                      ));
                                } else {
                                  AppRoutes.push(
                                      context,
                                      SetPassword(
                                          email: widget.email, otp: otp));
                                }
                              }
                              // AppRoutes.push(context, SignupScreen(otp: otp));
                            },
                            child: CustomButton(
                              width: width * .5,
                              height: height * .06,
                              color: lightmainColor,
                              title: "Verify",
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
