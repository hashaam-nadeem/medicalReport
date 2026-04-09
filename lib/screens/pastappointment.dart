import 'package:flutter/material.dart';
import 'package:medical_report/model/appointmentListmodel.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/textstyle.dart';

class PastAppointment extends StatelessWidget {
  var width, height;
  AppointmentResult appointmentResult;
  PastAppointment({@required this.appointmentResult});
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(width * .04),
      ),
      elevation: 4,
      child: Container(
        margin: EdgeInsets.only(top: height * .02),
        width: width,
        // height: height*.,
        padding: EdgeInsets.all(width * .02),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.only(right: width * .03),
                  width: width * .15,
                  height: height * .1,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                          image: AssetImage("images/doctor1.jpeg"),
                          fit: BoxFit.fill)),
                ),
                Expanded(
                    child: Column(
                  children: [
                    SizedBox(
                      height: height * .01,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "${appointmentResult.date}",
                          style: headingStyle.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: height * .015,
                          ),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          "${appointmentResult.doctorResult.name}",
                          style: headingStyle.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: height * .025,
                          ),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          "${appointmentResult.doctorResult.phone}",
                          style: headingStyle.copyWith(
                            // fontWeight: FontWeight.bold,
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          "Experience: ${appointmentResult.doctorResult.experience} years",
                          style: headingStyle.copyWith(
                            // fontWeight: FontWeight.bold,
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        )
                      ],
                    ),
                  ],
                ))
              ],
            ),
            Row(
              children: [],
            ),
            SizedBox(
              height: height * .02,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Card(
                  elevation: 3,
                  child: Container(
                    width: width * .9,
                    //  height: height*.06,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(width * .04)),
                    padding: EdgeInsets.all(width * .02),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  margin: EdgeInsets.only(right: width * .04),
                                  width: width * .2,
                                  height: height * .05,
                                  decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(width * .04),
                                      border: Border.all(color: Colors.grey)),
                                  padding: EdgeInsets.all(width * .01),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "4.8\t",
                                            style: headingStyle.copyWith(
                                              // fontWeight: FontWeight.bold,
                                              color: Colors.grey,
                                              fontSize: 14,
                                            ),
                                          ),
                                          Icon(Icons.star, color: mainColor)
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                               
                                
                              ],
                            ),
                            Container(
                              margin: EdgeInsets.only(right: width * .04),
                              width: width * .3,
                              height: height * .05,
                              decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.circular(width * .02),
                                  border: Border.all(color: Colors.grey),
                                  color: mainColor),
                              padding: EdgeInsets.all(width * .01),
                              child: Center(
                                child: Text(
                                  appointmentResult.type == 0
                                      ? "Appointment"
                                      : appointmentResult.type == 1
                                          ? "Walkin"
                                          : "",
                                  style: headingStyle.copyWith(
                                    // fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
