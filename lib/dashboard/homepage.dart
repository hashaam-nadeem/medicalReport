import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:medical_report/API/basehelper.dart';
import 'package:medical_report/model/alldepartmentmodel.dart';
import 'package:medical_report/model/singleton.dart';
import 'package:medical_report/screens/alldoctors.dart';
import 'package:medical_report/screens/allspecialist.dart';
import 'package:medical_report/screens/doctordetail.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/custombutton.dart';
import 'package:medical_report/utils/route.dart';
import 'package:medical_report/utils/textstyle.dart';
import 'package:medical_report/widgets/customappbar.dart';
import 'package:smooth_star_rating/smooth_star_rating.dart';

class HomePage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _HomePage();
  }
}

class _HomePage extends State<HomePage> {
  var width, height;
  List<String> images = [
    "images/banner1.jpeg",
    "images/banner2.jpeg",
    "images/banner3.jpeg",
    "images/banner4.jpeg",
  ];
  int _currentIndex = 0;
  List<T> map<T>(List list, Function handler) {
    List<T> result = [];
    for (var i = 0; i < list.length; i++) {
      result.add(handler(i, list[i]));
    }

    return result;
  }

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Scaffold(
      // backgroundColor: lightmainColor,
      appBar: RegistrationAppBar(
        context: context,
        notification: false,
        height: height * .1,
        title: "Home",
        pop: false,
      ),
      body: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(),
        padding: EdgeInsets.all(width * .03),
        child: Column(
          children: [
            Expanded(
                child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      SizedBox(
                        height: height * .02,
                      ),

                      Row(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          RichText(
                            text: TextSpan(
                              text: 'Let\'s Find Your \nDoctor\t',
                              style: headingStyle.copyWith(
                                  fontSize: height * .04,
                                  color: mainColor,
                                  fontWeight: FontWeight.bold),
                              children: <TextSpan>[
                                TextSpan(
                                    text: '',
                                    style: headingStyle.copyWith(
                                        fontSize: height * .04,
                                        color: Colors.blue[300],
                                        fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: height * .02,
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: MediaQuery.of(context).size.height * .2,
                            width: MediaQuery.of(context).size.width * .94,
                            child: CarouselSlider(
                              items: map<Widget>(
                                images,
                                (index, i) {
                                  return InkWell(
                                    child: Card(
                                      elevation: 3,
                                      child: Container(
                                        width:
                                            MediaQuery.of(context).size.width,
                                        child: ClipRRect(
                                          child: Stack(
                                              alignment: Alignment.topCenter,
                                              fit: StackFit.expand,
                                              children: <Widget>[
                                                Card(
                                                  elevation: 3,
                                                  child: Container(
                                                    width:
                                                        MediaQuery.of(context)
                                                            .size
                                                            .width,
                                                    decoration: BoxDecoration(
                                                      image: DecorationImage(
                                                          image: AssetImage(
                                                            "${images[index]}",
                                                          ),
                                                          fit: BoxFit.fill),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                        MediaQuery.of(context)
                                                                .size
                                                                .width *
                                                            .03,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                // Image.network(

                                                //   fit: BoxFit.fill,

                                                // ),
                                              ]),
                                        ),
                                      ),
                                    ),
                                    onTap: () {
                                      // Navigator.pushNamed(context, showImagePageRoute,
                                      //     arguments: i);
                                    },
                                  );
                                },
                              ).toList(),
                              options: CarouselOptions(
                                autoPlay: true,
                                enlargeCenterPage: true,
                                autoPlayAnimationDuration: Duration(seconds: 1),
                                viewportFraction: 0.75,
                                onPageChanged: (index, reason) {
                                  setState(() {
                                    _currentIndex = index;
                                  });
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                      // SizedBox(
                      //   height: height * .02,
                      // ),
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      //   children: [
                      //     services("images/ambulance.png", Colors.red,
                      //         "Ambulance"),
                      //     services("images/hospital-building.png",
                      //         Colors.orange[300], "Hospital"),
                      //     services("images/diagnostic.png", Colors.pink[300],
                      //         "Diagnostic"),
                      //   ],
                      // ),
                      SizedBox(
                        height: height * .02,
                      ),
                      GestureDetector(
                        onTap: () {
                          AppRoutes.push(context, AllDepartments());
                        },
                        child: CustomButton(
                          width: width * .5,
                          height: height * .06,
                          color: mainColor,
                          title: "Book Appointment",
                        ),
                      ),
                      SizedBox(
                        height: height * .03,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "All Departments",
                            style: headingStyle.copyWith(
                                fontSize: height * .025,
                                color: mainColor,
                                fontWeight: FontWeight.bold),
                          ),
                          InkWell(
                            splashColor: mainColor,
                            onTap: () {
                              AppRoutes.push(context, AllDepartments());
                            },
                            child: Text(
                              "View All",
                              style: headingStyle.copyWith(
                                  fontSize: height * .018,
                                  color: mainColor,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SliverToBoxAdapter(
                  child: Container(
                    width: width * .92,
                    height: height * .25,
                    // padding: EdgeInsets.only(left:width*.02,right: width*.02),
                    child: FutureBuilder<List<DepartmentResult>>(
                      future: BaseHelper().allDepartments(context),
                      builder: (context, snapshot) {
                        if (snapshot.hasData) {
                          if (snapshot.data.length == 0) {
                            return Center(
                              child: Text(
                                "No Department Found",
                                style: headingStyle.copyWith(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: mainColor),
                              ),
                            );
                          } else {
                            return ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, int index) {
                                return GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      User.userData.departmentResult =
                                          snapshot.data[index];
                                    });
                                    AppRoutes.push(
                                        context,
                                        AllDoctors(
                                          departmentId: snapshot.data[index].id,
                                        ));
                                  },
                                  child: Container(
                                    margin: EdgeInsets.only(
                                        top: height * .03,
                                        left: width * .02,
                                        right: width * .02,
                                        bottom: height * .03),
                                    padding: EdgeInsets.only(
                                        top: height * .02,
                                        bottom: height * .02),
                                    width: width * .4,
                                    // height: height*.14,
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(width * .06),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(
                                              color: Colors.black,
                                              blurRadius: 0.5,
                                              spreadRadius: 0.2)
                                        ]),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Container(
                                              width: width * .3,
                                              height: height * .1,
                                              child: Center(
                                                child: Image.asset(
                                                  "images/department.png",
                                                  width: width * .25,
                                                  height: height * .1,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: height * .02,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Flexible(
                                              child: Text(
                                                "${snapshot.data[index].name}",
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                textAlign: TextAlign.center,
                                                style: headingStyle.copyWith(
                                                    fontSize: 14,
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                              itemCount: snapshot.data.length,
                            );
                          }
                        } else {
                          return Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                      },
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      SizedBox(
                        height: height * .02,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Recommended for you.",
                            style: headingStyle.copyWith(
                                fontSize: height * .025,
                                color: mainColor,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SliverList(
                    delegate: SliverChildBuilderDelegate((context, int index) {
                  return GestureDetector(
                    onTap: () {},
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
                                      right: width * .02, bottom: height * .02),
                                  width: width * .3,
                                  height: height * .15,
                                  decoration: BoxDecoration(
                                      // shape: BoxShape.circle,
                                      borderRadius:
                                          BorderRadius.circular(width * .03),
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
                                                Icons.calendar_today_outlined,
                                                color: mainColor,
                                              ),
                                              Text(
                                                "\tDr Ali",
                                                maxLines: 1,
                                                textAlign: TextAlign.center,
                                                style: headingStyle.copyWith(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                          GestureDetector(
                                            onTap: () {},
                                            child: Icon(
                                              Icons.favorite_border_outlined,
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
                                            index.isEven
                                                ? "\tHeart Specialist"
                                                : "\tPsycologist",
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
                }, childCount: 10))
              ],
            )),
          ],
        ),
      ),
    );
  }

  Widget services(image, color, text) {
    return GestureDetector(
        onTap: () {},
        child: Container(
          width: width * .26,
          // height: height * .1,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(width * .02),
            color: color,
          ),
          padding: EdgeInsets.all(width * .03),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Image.asset(
                  "$image",
                  width: width * .15,
                  height: height * .04,
                  color: Colors.white,
                )
              ]),
              SizedBox(
                height: height * .02,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      "$text",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: headingStyle.copyWith(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ));
  }
}
