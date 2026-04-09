import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_custom_clippers/flutter_custom_clippers.dart';
import 'package:medical_report/API/databasehelper.dart';
import 'package:medical_report/model/singleton.dart';
import 'package:medical_report/screens/bookingscreen.dart';

import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/const.dart';
import 'package:medical_report/utils/custombutton.dart';
import 'package:medical_report/utils/route.dart';
import 'package:medical_report/utils/textstyle.dart';
import 'package:medical_report/widgets/customappbar.dart';
import 'package:smooth_star_rating/smooth_star_rating.dart';

class DoctoDetail extends StatefulWidget {
  var id;
  DoctoDetail({@required this.id});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _SaloonDetail();
  }
}

class _SaloonDetail extends State<DoctoDetail> {
  var width, height;
  var selectedOption = 1;
  var selectedserviceOption = 1;
  double rating = 1;

  bool about = false, services = false, gallery = false, reviews = false;
  bool favourite = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    DataBaseHelper().getDoctorMapList().then((value) {
      if (value.isEmpty) {
      } else {
        for (int i = 0; i < value.length; i++) {
          // print(value[i]['name']);
          if(User.userData.doctorResult.id==value[i]['id'])
          {
            setState(() {
            favourite = true;
          });
          }
          
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: GestureDetector(
        onTap: () {
          AppRoutes.push(context, BookingScreen(
            doctorId: User.userData.doctorResult.id,
            departmentId: User.userData.doctorResult.departmentId,
          ));
        },
        child: Padding(
          padding: EdgeInsets.only(
              bottom: height * .02, left: height * .02, right: height * .02),
          child: CustomButton(
            width: width * .8,
            height: height * .06,
            color: mainColor,
            title: "Book Appointment",
          ),
        ),
      ),
      appBar: RegistrationAppBar(
        context: context,
        height: height * .1,
        notification: false,
        title: "Doctor Detail",
        pop: true,
      ),
      body: Container(
          width: width,
          height: height,
          child: Column(
            children: [
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    SliverAppBar(
                      snap: false,
                      pinned: false,
                      floating: false,
                      toolbarHeight: height * .25,

                      flexibleSpace: FlexibleSpaceBar(
                        centerTitle: true,
                        title: Row(
                          children: [
                            Container(
                              width: width,
                              height: height * .27,
                              child: Stack(
                                children: [
                                  Align(
                                    alignment: Alignment.topCenter,
                                    child: ClipPath(
                                      clipper: DiagonalPathClipperTwo(),
                                      child: Container(
                                        width: width,
                                        height: height * .25,
                                        decoration: BoxDecoration(
                                            image: DecorationImage(
                                                image: AssetImage(
                                                    "images/banner1.jpeg"),
                                                fit: BoxFit.fill)),
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment.bottomRight,
                                    child: Container(
                                      margin:
                                          EdgeInsets.only(top: height * .06),
                                      width: width * .35,
                                      height: height * .12,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(color: mainColor),
                                          image: DecorationImage(
                                              image: AssetImage(
                                                  "images/doctor1.jpeg"),
                                              fit: BoxFit.fill)),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ), //FlexibleSpaceBar
                      expandedHeight: height * .03,
                      backgroundColor: Colors.white,
                      leading: Padding(
                        padding: EdgeInsets.only(bottom: height * .28),
                        child: IconButton(
                          icon: Icon(
                            Icons.arrow_back_ios,
                            color: Colors.white,
                          ),
                          tooltip: '',
                          onPressed: () {
                            AppRoutes.pop(context);
                          },
                        ),
                      ), //IconButton
                    ), //SliverAppBar
                    SliverToBoxAdapter(
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "${User.userData.doctorResult.name}",
                                style: headingStyle.copyWith(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: mainColor),
                              )
                            ],
                          ),
                          SizedBox(
                            height: height * .02,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Flexible(
                                child: Text(
                                  "${User.userData.doctorResult.about}",
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: headingStyle.copyWith(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: greyColor),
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
                              SmoothStarRating(
                                  allowHalfRating: false,
                                  // onRated: (v) {
                                  //  },
                                  starCount: 5,
                                  rating: 4,
                                  size: height * .03,
                                  isReadOnly: true,
                                  // fullRatedIconData: Icons.blur_off,
                                  // halfRatedIconData: Icons.blur_on,
                                  color: mainColor,
                                  borderColor: lightmainColor,
                                  spacing: 0.0),
                              SizedBox(
                                width: width * .02,
                              ),
                              Text(
                                "4.0",
                                style: headingStyle.copyWith(
                                    fontSize: 14,
                                    color: greyColor,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: height * .02,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              options("Basic Info", 1),
                              // options("Portfolio", 2),
                              options("Review", 3),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SliverToBoxAdapter(
                        child: selectedOption == 1
                            ? _about()
                            : selectedOption == 3
                                ? Container()
                                : Container()),
                    selectedOption == 3
                        ? SliverList(
                            delegate: SliverChildBuilderDelegate(
                                (context, int index) {
                            return GestureDetector(
                              onTap: () {},
                              child: Container(
                                width: width * .27,
                                margin: EdgeInsets.only(
                                    right: width * .03,
                                    top: height * .02,
                                    left: width * .03),
                                // height: height * .15,
                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.circular(width * .03),
                                ),
                                // padding: EdgeInsets.all(width*.02),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          margin: EdgeInsets.only(
                                              right: width * .02,
                                              bottom: height * .02),
                                          width: width * .16,
                                          height: height * .08,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              image: DecorationImage(
                                                  image: AssetImage(index.isEven
                                                      ? "images/doctor1.jpeg"
                                                      : "images/doctor2.jpeg"),
                                                  fit: BoxFit.fill)),
                                        ),
                                        Expanded(
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    "name",
                                                    maxLines: 1,
                                                    textAlign: TextAlign.center,
                                                    style:
                                                        headingStyle.copyWith(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: mainColor,
                                                    ),
                                                  ),
                                                  Text(
                                                    index.isEven
                                                        ? "2 hour ago"
                                                        : "6 hour ago",
                                                    maxLines: 1,
                                                    textAlign: TextAlign.center,
                                                    style:
                                                        headingStyle.copyWith(
                                                      fontSize: 14,
                                                      color: greyColor,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height: height * .01,
                                              ),
                                              Row(
                                                // mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  SmoothStarRating(
                                                      allowHalfRating: false,
                                                      // onRated: (v) {
                                                      //  },
                                                      starCount: 5,
                                                      rating: 4.0,
                                                      size: height * .03,
                                                      isReadOnly: true,
                                                      // fullRatedIconData: Icons.blur_off,
                                                      // halfRatedIconData: Icons.blur_on,
                                                      color: mainColor,
                                                      borderColor:
                                                          lightmainColor,
                                                      spacing: 0.0),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: height * .01,
                                    ),
                                    Row(
                                      children: [
                                        Flexible(
                                          child: Text(
                                            "Ben Johnson is very friendly and polite. When I came to her in August 2019. She made a proper…",
                                            maxLines: 2,
                                            // textAlign: TextAlign.center,
                                            style: headingStyle.copyWith(
                                              fontSize: 14,
                                              color: greyColor,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Container(
                                      margin:
                                          EdgeInsets.only(top: height * .01),
                                      width: width * .85,
                                      height: 2,
                                      color: Colors.grey[350],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }, childCount: 10))
                        : SliverToBoxAdapter(
                            child: Container(),
                          )
                  ],
                ),
              ),
              //  Row(
              //         mainAxisAlignment: MainAxisAlignment.center,
              //         children: [
              //           GestureDetector(
              //             onTap: () {
              //                 print("Sadas"+ "${employees.length}");
              //                 print(snapshot.data.result.bookingPerday);
              //               AppRoutes.push(context, BookingScreen(
              //                 price: snapshot.data.result.bookingPerday,
              //                 employees: snapshot.data.result.emploees,
              //               ));
              //             },
              //             child: Container(
              //               margin: EdgeInsets.only(top: height * .02),
              //               width: width * .8,
              //               height: height * .06,
              //               decoration: BoxDecoration(
              //                   borderRadius: BorderRadius.circular(width * .06),
              //                   color: redColor),
              //               child: Center(
              //                   child: Text(
              //                 "Book Now",
              //                 maxLines: 1,
              //                 // textAlign: TextAlign.center,
              //                 style: headingStyle.copyWith(
              //                   fontSize: 15,
              //                   color: white,
              //                 ),
              //               )),
              //             ),
              //           ),
              //         ],
              //       )

              //  ,
              SizedBox(
                height: height * .02,
              ),
            ],
          )),
    );
  }

  Widget _about() {
    return Container(
      margin: EdgeInsets.only(left: width * .04, right: width * .04),
      width: width * .98,
      child: Column(
        children: [
          SizedBox(
            height: height * .02,
          ),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     Text(
          //       "Opening Hours",
          //       style: headingStyle.copyWith(
          //           fontSize: 16, fontWeight: FontWeight.bold),
          //     ),
          //   ],
          // ),
          // SizedBox(
          //   height: height * .02,
          // ),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     Row(
          //       children: [
          //         Container(
          //           margin: EdgeInsets.only(right: width * .02),
          //           width: width * .05,
          //           height: height * .02,
          //           decoration: BoxDecoration(
          //               shape: BoxShape.circle, color: Colors.green[300]),
          //         ),
          //         Text(
          //           "Monday - Friday",
          //           style:
          //               headingStyle.copyWith(fontSize: 14, color: mainColor),
          //         ),
          //       ],
          //     ),
          //     Text(
          //       "9:00am - 6:00pm ",
          //       style: headingStyle.copyWith(fontSize: 14, color: mainColor),
          //     ),
          //   ],
          // ),

          // SizedBox(
          //   height: height * .01,
          // ),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     Row(
          //       children: [
          //         Container(
          //           margin: EdgeInsets.only(right: width * .02),
          //           width: width * .05,
          //           height: height * .02,
          //           decoration: BoxDecoration(
          //               shape: BoxShape.circle, color: Colors.green[300]),
          //         ),
          //         Text(
          //           "Monday - Friday",
          //           style:
          //               headingStyle.copyWith(fontSize: 14, color: blueColor),
          //         ),
          //       ],
          //     ),
          //     Text(
          //       "8:30am - 9:00pm ",
          //       style: headingStyle.copyWith(fontSize: 14, color: redColor),
          //     ),
          //   ],
          // ),

          // SizedBox(
          //   height: height * .02,
          // ),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     Text(
          //       "Address",
          //       style: headingStyle.copyWith(
          //           fontSize: 16, fontWeight: FontWeight.bold),
          //     ),
          //   ],
          // ),
          SizedBox(
            height: height * .02,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  "Experience: ${User.userData.doctorResult.experience}",
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style:
                      headingStyle.copyWith(fontSize: 14, color: Colors.black),
                ),
              ),
              GestureDetector(
                onTap: () {
                  DataBaseHelper().getDoctorMapList().then((value) {
                    print("All doctors: $value");
                    if (value.isEmpty) {
                      print("no data found");
                      Map<String, dynamic> data = {
                        'id': "${User.userData.doctorResult.id}",
                        'name': "${User.userData.doctorResult.name}",
                        'email': "${User.userData.doctorResult.email}",
                        'phone': "${User.userData.doctorResult.phone}",
                        "departmentName":
                            "${User.userData.departmentResult.name}",
                        "department_id":
                            "${User.userData.doctorResult.departmentId}",
                        "experiance_in_years":
                            "${User.userData.doctorResult.experience}",
                        'about': "${User.userData.doctorResult.about}"
                      };
                      print("map data: $data");
                      DataBaseHelper().insertDoctorData(data);
                      setState(() {
                        favourite = true;
                      });
                    } else {
                      for (int i = 0; i < value.length; i++) {
                        print(value[i]['name']);
                        if (value[i]['id'] == User.userData.doctorResult.id) {
                          showAlertDialog(context, "Already Exist");
                        } else {
                          Map<String, dynamic> data = {
                            'id': "${User.userData.doctorResult.id}",
                            'name': "${User.userData.doctorResult.name}",
                            'email': "${User.userData.doctorResult.email}",
                            'phone': "${User.userData.doctorResult.phone}",
                            "department_id":
                                "${User.userData.doctorResult.departmentId}",
                            "departmentName":
                                "${User.userData.departmentResult.name}",
                            "experiance_in_years":
                                "${User.userData.doctorResult.experience}",
                            'about': "${User.userData.doctorResult.about}"
                          };
                          print("map data: $data");

                          DataBaseHelper().insertDoctorData(data);
                          setState(() {
                            favourite = true;
                          });
                        }
                      }
                    }
                  });
                },
                child: Icon(
                  Icons.favorite,
                  color: favourite == true ? Colors.red : Colors.grey,
                ),
              ),
            ],
          ),
          SizedBox(
            height: height * .02,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  "Email: ${User.userData.doctorResult.email}",
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style:
                      headingStyle.copyWith(fontSize: 14, color: Colors.black),
                ),
              ),
            ],
          ),
          SizedBox(
            height: height * .01,
          ),
          Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "contact: ${User.userData.doctorResult.phone}",
                style: headingStyle.copyWith(
                  color: Colors.black,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(
            height: height * .02,
          ),
        ],
      ),
    );
  }

  Widget _reviews() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(left: width * .03, right: width * .03),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Write your Review",
                style: headingStyle.copyWith(color: greyColor, fontSize: 14),
              ),
              SmoothStarRating(
                  allowHalfRating: true,
                  onRated: (v) {
                    setState(() {
                      rating = v;
                    });
                  },
                  starCount: 5,
                  rating: rating,
                  size: height * .03,
                  isReadOnly: false,
                  // fullRatedIconData: Icons.blur_off,
                  // halfRatedIconData: Icons.blur_on,
                  color: mainColor,
                  borderColor: lightmainColor,
                  spacing: 0.0),
            ],
          ),
        ),
        SizedBox(
          height: height * .02,
        ),
      ],
    );
  }

  Widget options(text, id) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedOption = id;
        });
      },
      child: Container(
        // width: width * .2,
        height: height * .05,
        child: Row(
          children: [
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "$text",
                      textAlign: TextAlign.center,
                      style: headingStyle.copyWith(
                          fontSize: 18,
                          color: selectedOption == id
                              ? mainColor
                              : Colors.grey[400]),
                    ),
                  ],
                ),
                SizedBox(
                  height: height * .01,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: width * .25,
                      height: 3,
                      color: selectedOption == id ? mainColor : Colors.white,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
