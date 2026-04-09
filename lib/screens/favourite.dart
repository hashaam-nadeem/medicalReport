import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:medical_report/API/databasehelper.dart';
import 'package:medical_report/screens/sqlitedoctordetail.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/route.dart';
import 'package:medical_report/utils/textstyle.dart';
import 'package:medical_report/widgets/customappbar.dart';
import 'package:smooth_star_rating/smooth_star_rating.dart';

class FavouriteScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _favouriteScreen();
  }
}

class _favouriteScreen extends State<FavouriteScreen> {
  var width, height;
  var doctorData;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    DataBaseHelper().getDoctorMapList().then((value) {
      if (value.isEmpty) {
      } else {
        setState(() {
          doctorData = value;
        });
      }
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
          title: "Favourite",
          pop: false,
        ),
        body: Container(
            width: width,
            height: height,
            child: doctorData == null
                ? Center(
                        child: Text(
                          "No Data Found",
                          style: headingStyle.copyWith(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      )
                : doctorData.length == 0
                    ? Center(
                        child: Text(
                          "No Data Found",
                          style: headingStyle.copyWith(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      )
                    : Column(
                        children: [
                          Expanded(
                            child: CustomScrollView(
                              slivers: [
                                SliverList(
                                    delegate: SliverChildBuilderDelegate(
                                        (context, int index) {
                                  return GestureDetector(
                                    onTap: () {
                                      AppRoutes.push(context, SqliteDoctoDetail(
                                        data: doctorData[index],
                                        
                                      ));
                                    },
                                    child: Card(
                                      elevation: 2,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(width * .04),
                                      ),
                                      child: Container(
                                        width: width * .27,
                                        margin: EdgeInsets.only(
                                            right: width * .03,
                                            top: height * .02,
                                            left: width * .03),
                                        // height: height * .15,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              width * .03),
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
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              width * .03),
                                                      image: DecorationImage(
                                                          image: AssetImage(index
                                                                  .isEven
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
                                                          Row(
                                                            children: [
                                                              Icon(
                                                                Icons
                                                                    .calendar_today_outlined,
                                                                color:
                                                                    mainColor,
                                                              ),
                                                              Text(
                                                                "\t${doctorData[index]['name']}",
                                                                maxLines: 1,
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                                style:
                                                                    headingStyle
                                                                        .copyWith(
                                                                  fontSize: 16,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  color: Colors
                                                                      .black,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          GestureDetector(
                                                            onTap: () {
                                                                
                                                              DataBaseHelper()
                                                                  .deleteDoctor(
                                                                      "${doctorData[index]['id']}");
                                                                    
                                                              DataBaseHelper()
                                                                  .getDoctorMapList()
                                                                  .then(
                                                                      (value) {
                                                                if (value
                                                                    .isEmpty) {
                                                                      setState(() {
                                                                        doctorData=null;
                                                                      });
                                                                } else {
                                                                  setState(() {
                                                                    doctorData=null;
                                                                    doctorData =
                                                                        value;
                                                                  });
                                                                }
                                                              });
                                                            },
                                                            child: Icon(
                                                              Icons.favorite,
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
                                                            "${doctorData[index]['departmentName']}",
                                                            maxLines: 1,
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: headingStyle
                                                                .copyWith(
                                                              fontSize: 14,
                                                              color:
                                                                  Colors.black,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        // mainAxisAlignment: MainAxisAlignment.center,
                                                        children: [
                                                          SmoothStarRating(
                                                              allowHalfRating:
                                                                  false,
                                                              // onRated: (v) {
                                                              //  },
                                                              starCount: 5,
                                                              rating: 4.0,
                                                              size:
                                                                  height * .03,
                                                              isReadOnly: true,
                                                              // fullRatedIconData: Icons.blur_off,
                                                              // halfRatedIconData: Icons.blur_on,
                                                              color:
                                                                  Colors.orange,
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
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                }, childCount: doctorData.length))
                              ],
                            ),
                          ),
                        ],
                      )));
  }
}
