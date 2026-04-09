import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medical_report/API/basehelper.dart';
import 'package:medical_report/dashboard/mainscreen.dart';
import 'package:medical_report/model/singleton.dart';

import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/const.dart';
import 'package:medical_report/utils/route.dart';
import 'package:medical_report/utils/textstyle.dart';
import 'package:medical_report/widgets/customappbar.dart';

class BookingScreen extends StatefulWidget {
  var doctorId;
  var departmentId;
  BookingScreen({@required this.doctorId,@required this.departmentId});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _BookingScreen();
  }
}

class _BookingScreen extends State<BookingScreen> {
  var width, height;
  var selectedBarder;
  var selectedSlot;
  bool walkIn = false;
  List<String> slots = List<String>();
  DateTime _selectedValue = DateTime.now();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    BaseHelper()
        .getdoctorSlots(
            User.userData.doctorResult.id,
            "${_selectedValue.day}-${_selectedValue.month}-${_selectedValue.year}",
            context)
        .then((value) {
      setState(() {
        if (value == []) {
        } else {
          for (int i = 0; i < value.length; i++) {
            slots.add(value[i].toString());
          }
        }
      });
    });
  }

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
        title: "Booking",
        pop: true,
      ),
      body: Container(
        width: width,
        height: height,
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: Container(
                width: width,
                height: height * .35,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(
                          "images/banner2.jpeg",
                        ),
                        fit: BoxFit.fill)),
                padding: EdgeInsets.only(top: height * .08, left: width * .04),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                  width: width,
                  height: height * .65,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(width * .06),
                        topRight: Radius.circular(width * .06),
                      )),
                  padding: EdgeInsets.all(width * .06),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: width * .88,
                            height: height * .12,
                            child: DatePicker(
                              DateTime.now(),
                              initialSelectedDate: DateTime.now(),
                              selectionColor: mainColor,
                              selectedTextColor: Colors.white,
                              onDateChange: (date) {
                                // New date selected
                                setState(() {
                                  _selectedValue = date;
                                });
                                slots.clear();
                                BaseHelper()
                                    .getdoctorSlots(
                                        User.userData.doctorResult.id,
                                        "${_selectedValue.day}-${_selectedValue.month}-${_selectedValue.year}",
                                        context)
                                    .then((value) {
                                  
                                  setState(() {
                                    if (value == []) {
                                    } else {
                                      for (int i = 0; i < value.length; i++) {
                                        slots.add(value[i].toString());
                                      }
                                      //  = value;
                                    }
                                  });
                                });
                              },
                            ),
                          )
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: width * .85,
                            height: height * .08,
                            decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadius.circular(width * .01),
                                color: Colors.white),
                            padding: EdgeInsets.all(width * .02),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          walkIn = false;
                                        });
                                      },
                                      child: Container(
                                        width: width * .4,
                                        height: height * .05,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                                width * .02),
                                            color: walkIn == false
                                                ? mainColor
                                                : lightmainColor),
                                        child: Center(
                                          child: Text(
                                            "Appointment",
                                            style: headingStyle.copyWith(
                                                color: Colors.white),
                                          ),
                                        ),
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          walkIn = true;
                                        });
                                      },
                                      child: Container(
                                        width: width * .4,
                                        height: height * .05,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                                width * .02),
                                            color: walkIn == true
                                                ? mainColor
                                                : lightmainColor),
                                        child: Center(
                                          child: Text(
                                            "WalkIn",
                                            style: headingStyle.copyWith(
                                                color: Colors.white),
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                      SizedBox(
                        height: height * .01,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            "Available Slot",
                            maxLines: 1,
                            textAlign: TextAlign.center,
                            style: headingStyle.copyWith(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: height * .03,
                      ),
                      Expanded(
                          // width: width * .8,
                          // height: height * .45,
                          child: slots.length == 0
                              ? Center(
                                  child: Text(
                                    "No Slot Available",
                                    style: headingStyle.copyWith(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),
                                  ),
                                )
                              : GridView.count(
                                  crossAxisCount: 3,
                                  childAspectRatio: 5.5 / 1.7,
                                  mainAxisSpacing: 10.0,
                                  crossAxisSpacing: width * .02,
                                  children:
                                      List.generate(slots.length, (index) {
                                    return GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          selectedSlot = slots[index];
                                        });
                                      },
                                      child: Container(
                                          padding: EdgeInsets.all(5.0),
                                          width: width * .25,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(
                                                  width * .02),
                                              border: Border.all(
                                                  color: selectedSlot ==
                                                          slots[index]
                                                      ? mainColor
                                                      : Colors.grey[100],
                                                  width: 2)
                                              // boxShadow: [
                                              //   BoxShadow(
                                              //       color: Colors.black,
                                              //       spreadRadius: 0.2,
                                              //       blurRadius: 0.2)
                                              // ],
                                              // borderRadius: BorderRadius.circular(12),
                                              // border: Border.all(
                                              //     color:
                                              //         Theme.of(context).primaryColor,
                                              //     width: 2),
                                              ),
                                          child: Center(
                                              child: Text(
                                                  "${slots[index]}",
                                                  maxLines: 1,
                                                  textHeightBehavior:
                                                      TextHeightBehavior(
                                                          applyHeightToFirstAscent:
                                                              false,
                                                          applyHeightToLastDescent:
                                                              false),
                                                  textAlign: TextAlign.center,
                                                  overflow: TextOverflow.clip,
                                                  style: headingStyle.copyWith(
                                                      fontSize: 16,
                                                      color: mainColor,
                                                      fontWeight:
                                                          FontWeight.normal)))),
                                    );
                                  }))),
                      SizedBox(
                        height: height * .01,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              if (selectedSlot == null) {
                                showAlertDialog(context, "please select Slot");
                              } else {
                                BaseHelper()
                                    .bookAppointment(
                                        "${widget.doctorId}",
                                        "${widget.departmentId}",
                                        "${_selectedValue.year}-${_selectedValue.month}-${_selectedValue.day}",
                                        selectedSlot,
                                        walkIn == true ? 1 : 0,
                                        context)
                                    .then((value) {
                                  print(value);
                                  if (value['error'] == true) {
                                    showAlertDialog(
                                        context, "${value['message']}");
                                  } else {
                                    AppRoutes.makeFirst(context, MainScreen());
                                    showAlertDialog(
                                        context, "${value['message']}");
                                  }
                                });
                              }
                              //     .then((value) {
                              //   if (value['statusCode'] == 200) {
                              //     AppRoutes.replace(
                              //         context, BookingSuccess());
                              //     toast(context, "Successfully registered!");
                              //   } else {
                              //     toast(context, "${value['msg']}!");
                              //   }
                              // });
                            },
                            child: Container(
                              width: width * .8,
                              height: height * .06,
                              decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.circular(width * .02),
                                  color: mainColor),
                              child: Center(
                                  child: Text(
                                "Book",
                                maxLines: 1,
                                // textAlign: TextAlign.center,
                                style: headingStyle.copyWith(
                                  fontSize: 15,
                                  color: Colors.white,
                                ),
                              )),
                            ),
                          ),
                        ],
                      ),
                    ],
                  )),
            ),
          ],
        ),
      ),
    );
    ;
  }
}
