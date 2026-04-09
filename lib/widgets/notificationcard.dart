import 'package:flutter/material.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/textstyle.dart';

class NotificationCard extends StatelessWidget {
  var width, height;
  var index;
  NotificationCard({@required this.index});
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
                          "7/11/2020",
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
                          "Phone Cell",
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
                          "Dr Roboto kail",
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
                          "Cardiologist, un mehta hospital",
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
                          index.isEven?
                          "Booking Cancelled"
                          :
                          "Booking Approved",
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
            
          ],
        ),
      ),
    );
  }
}
