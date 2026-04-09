import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_picker/flutter_picker.dart';
import 'package:medical_report/API/basehelper.dart';
import 'package:medical_report/screens/login.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/const.dart';
import 'package:medical_report/utils/custombutton.dart';
import 'package:medical_report/utils/customtextfield.dart';
import 'package:medical_report/utils/route.dart';
import 'package:medical_report/utils/textstyle.dart';

class SignupScreen extends StatefulWidget {
  var otp;
  var email;
  SignupScreen({@required this.otp, @required this.email});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _languageScreen();
  }
}

class _languageScreen extends State<SignupScreen> {
  var width, height;

  DateTime selectedDate;
  bool isNumber = false;
  var selectedGender;
  List<String> gender = ["Male", "Female"];
  TextEditingController address = TextEditingController();
  TextEditingController name = TextEditingController();

  TextEditingController phone = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirmpassword = TextEditingController();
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
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("images/mainbanner.jpeg",
                      width: width, fit: BoxFit.fill, height: height * .2)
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
                child: Container(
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
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: height * .02,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomTextField(
                              controller: name,
                              pass: false,
                              width: width * .7,
                              number: false,
                              keyboardTypenumeric: false,
                              title: "Name",
                              height: height * 08,
                            ),
                          ],
                        ),
                        SizedBox(
                          height: height * .02,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomTextField(
                              controller: address,
                              pass: false,
                              width: width * .7,
                              number: false,
                              keyboardTypenumeric: false,
                              title: "Address",
                              height: height * 08,
                            ),
                          ],
                        ),
                        // SizedBox(
                        //   height: height * .03,
                        // ),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.center,
                        //   children: [
                        //     CustomTextField(
                        //       controller: email,
                        //       pass: false,
                        //       width: width * .7,
                        //       number: true,
                        //       keyboardTypenumeric: false,
                        //       title: "Email",
                        //       height: height * 08,
                        //     ),
                        //   ],
                        // ),
                        SizedBox(
                          height: height * .03,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomTextField(
                              controller: phone,
                              pass: false,
                              width: width * .7,
                              number: true,
                              keyboardTypenumeric: false,
                              title: "Phone",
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
                            Container(
                              // margin: EdgeInsets.only(top: height * .02),
                              width: width * .7,
                              height: height * .06,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                    MediaQuery.of(context).size.width * .06),
                                color: Colors.white,
                                // border: Border.all(color: lightGolden),
                              ),
                              padding: EdgeInsets.only(
                                  left: MediaQuery.of(context).size.width * .03,
                                  right: MediaQuery.of(context).size.width * .02),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton(
                                  isExpanded: true,
                                  iconEnabledColor: mainColor,
                                  hint: Text("Select Gender"),
                                  items: gender.map((item) {
                                    return new DropdownMenuItem(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Text("$item"),
                                        ],
                                      ),
                                      value: item,
                                    );
                                  }).toList(),
                                  onChanged: (newVal) {
                                    setState(() {
                                      print(newVal);
                                      selectedGender = newVal;
                                    });
                                    // print(_propertyTypeSelected);
                                  },
                                  value: selectedGender,
                                  dropdownColor: Colors.white,
                                ),
                              ),
                            )
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                                onTap: () {
                                  Picker(
                                      hideHeader: true,
                                      adapter: DateTimePickerAdapter(),
                                      title: Text("Select Date"),
                                      selectedTextStyle:
                                          TextStyle(color: Colors.blue),
                                      onConfirm: (Picker picker, List value) {
                                        print((picker.adapter
                                                as DateTimePickerAdapter)
                                            .value);
                                        setState(() {
                                          if (value != null) {
                                            selectedDate = (picker.adapter
                                                    as DateTimePickerAdapter)
                                                .value;
                                          }
                                          // sDate =
                                          //     (picker.adapter as DateTimePickerAdapter).value;
                                          // // "${(picker.adapter as DateTimePickerAdapter).value.year}-${(picker.adapter as DateTimePickerAdapter).value.month}-${(picker.adapter as DateTimePickerAdapter).value.day}";
                                          // eDate = null;
                                        });
                                        //getMerchantOrderHistory(context, sDate, eDate);
                                      }).showDialog(context);
                                },
                                child: Container(
                                  margin: EdgeInsets.only(top: height * .02),
                                  width: width * .7,
                                  height: height * .06,
                                  decoration: BoxDecoration(
                                    // borderRadius:
                                        // BorderRadius.circular(width * .06),
                                        border: Border(
                                          bottom: BorderSide(
                                            color: mainColor
                                          )
                                        ),
                                    color: Colors.white,
                                  ),
                                  padding: EdgeInsets.all(width * .02),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            selectedDate != null
                                                ? "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}"
                                                : "date of birth",
                                            style: headingStyle.copyWith(
                                              fontSize: 16,
                                            ),
                                          ),
                                          Icon(Icons.calendar_today,
                                              color: mainColor)
                                        ],
                                      ),
                                    ],
                                  ),
                                )),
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
                            CustomTextField(
                              controller: confirmpassword,
                              pass: true,
                              width: width * .7,
                              title: "Confirm Password",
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
                              onTap: () {
                                if (name.text.isEmpty ||
                                    address.text.isEmpty ||
                                    phone.text.isEmpty ||
                                    password.text.isEmpty ||
                                    confirmpassword.text.isEmpty) {
                                  showAlertDialog(
                                      context, "please enter required fields!");
                                } else if (password.text !=
                                    confirmpassword.text) {
                                  showAlertDialog(
                                      context, "password doesn't match!");
                                } else if (selectedDate == null) {
                                  showAlertDialog(
                                      context, "please select date of birth!");
                                } else {
                                  BaseHelper()
                                      .verifyOtp(
                                          name.text,
                                          widget.email,
                                          phone.text,
                                          password.text,
                                          selectedGender == "Male" ? 1 : 0,
                                          widget.otp,
                                          "${selectedDate.day}-${selectedDate.month}-${selectedDate.year}",
                                          address.text,
                                          context)
                                      .then((value) {
                                    print("sign up response: $value");
                                    if (value.toString().contains(
                                        "The contact number has already been taken")) {
                                      showAlertDialog(
                                          context, "${value['contact_number']}");
                                    } else if (value['error'] == true) {
                                      showAlertDialog(
                                          context, "${value['message']}");
                                    } else {
                                      AppRoutes.makeFirst(context, LoginScreen());
                                      showAlertDialog(
                                          context, "Successfully Registered!");
                                    }
                                  });
                                }
                              },
                              child: CustomButton(
                                width: width * .5,
                                height: height * .06,
                                color: mainColor,
                                title: "SIGN Up",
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
                                AppRoutes.replace(
                                    context,
                                    LoginScreen(
                                        // screen: 0,
                                        ));
                              },
                              child: Text(
                                "Already have an Account? SIGN IN",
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
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
