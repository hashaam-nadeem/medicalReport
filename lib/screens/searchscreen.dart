import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:medical_report/API/basehelper.dart';
import 'package:medical_report/model/alldoctormodel.dart';
import 'package:medical_report/model/singleton.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/route.dart';
import 'package:medical_report/utils/textstyle.dart';
import 'package:medical_report/widgets/customappbar.dart';
import 'package:smooth_star_rating/smooth_star_rating.dart';

import 'doctordetail.dart';

class SearchScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _favouriteScreen();
  }
}

class _favouriteScreen extends State<SearchScreen> {
  var width, height;
  List<DoctorResult> doctorResult=List<DoctorResult>();
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: RegistrationAppBar(
          context: context,
          notification: false,
          height: height * .1,
          title: "Search",
          pop: false,
        ),
        body: Container(
          width: width,
          height: height,
          padding: EdgeInsets.all(width * .02),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: width * .9,
                    height: height * .08,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(width * .03),
                        color: Colors.white),
                    child: TextField(
                      onChanged: (value)
                      {
                        doctorResult=List<DoctorResult>();
                        BaseHelper().searchDoctor(value.toString(),context).then((val){
                          setState(() {
                            doctorResult=val;
                          });
                        });
                      },
                      decoration: InputDecoration(
                        hintText: "Search Here",
                      ),
                    ),
                  )
                ],
              ),
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    SliverList(
                        delegate:
                            SliverChildBuilderDelegate((context, int index) {
                      return GestureDetector(
                        onTap: () {
                            setState(() {
                                  User.userData.doctorResult =
                                      doctorResult[index];
                                });
                                AppRoutes.push(context, DoctoDetail(
                                  
                                ));
                        },
                        child: Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(width * .04),
                          ),
                          child: Container(
                            width: width * .27,
                            margin: EdgeInsets.only(
                                right: width * .03,
                                top: height * .02,
                                left: width * .03),
                            // height: height * .15,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(width * .03),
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
                                      width: width * .3,
                                      height: height * .15,
                                      decoration: BoxDecoration(
                                          // shape: BoxShape.circle,
                                          borderRadius: BorderRadius.circular(
                                              width * .03),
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
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  Icon(
                                                    Icons
                                                        .calendar_today_outlined,
                                                    color: mainColor,
                                                  ),
                                                  Text(
                                                    "\t${doctorResult[index].name}",
                                                    maxLines: 1,
                                                    textAlign: TextAlign.center,
                                                    style:
                                                        headingStyle.copyWith(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              GestureDetector(
                                                onTap: () {},
                                                child: Icon(
                                                  Icons
                                                      .favorite_border_outlined,
                                                  color: Colors.red,
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                            height: height * .01,
                                          ),
                                          Row(
                                            children: [
                                              Text(
                                               "${doctorResult[index].departmentId}",
                                                maxLines: 1,
                                                textAlign: TextAlign.center,
                                                style: headingStyle.copyWith(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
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
                                                  color: Colors.orange,
                                                  borderColor: lightmainColor,
                                                  spacing: 0.0),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }, childCount: doctorResult.length))
                  ],
                ),
              ),
            ],
          ),
        ));
  }
}
