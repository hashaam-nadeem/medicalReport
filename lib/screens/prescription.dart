import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medical_report/API/basehelper.dart';
import 'package:medical_report/model/prescriptionmodel.dart';
import 'package:medical_report/screens/prescriptiondetail.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/custombutton.dart';
import 'package:medical_report/utils/route.dart';
import 'package:medical_report/utils/textstyle.dart';
import 'package:medical_report/widgets/customappbar.dart';

class PrescriptionScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _prescription();
  }
}

class _prescription extends State<PrescriptionScreen> {
  var width, height;
  var selectedOption;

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
        title: "Prescription",
        pop: true,
      ),
      body: Container(
        width: width,
        height: height,
        padding: EdgeInsets.all(width * .03),
        child: Column(
          children: [
            SizedBox(
              height: height * .02,
            ),
            Expanded(
              child: FutureBuilder<List<PrescriptionResult>>(
                future: BaseHelper().getallPrescription(context),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    if (snapshot.data.length == 0) {
                      return Center(
                        child: Text(
                          "no Prescription Found",
                          style: headingStyle.copyWith(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      );
                    } else {
                      return ListView.builder(
                        itemCount: snapshot.data.length,
                        itemBuilder: (BuildContext context, int index) {
                          return GestureDetector(
                              onTap: () {},
                              child: Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(width * .04),
                                ),
                                elevation: 4,
                                child: Container(
                                  width: width * .9,
                                  decoration: BoxDecoration(
                                    borderRadius:
                                        BorderRadius.circular(width * .04),
                                    color: Colors.white,
                                  ),
                                  // height: height*,
                                  padding: EdgeInsets.all(width * .03),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          Text(
                                            "${snapshot.data[index].appointmentResult.date}",
                                            style: headingStyle.copyWith(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold),
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: height * .02,
                                      ),
                                      Row(
                                        // mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          Text(
                                            "${snapshot.data[index].doctorResult.name}",
                                            style: headingStyle.copyWith(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold),
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: height * .02,
                                      ),
                                      Row(
                                        // mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          Text(
                                            "Experience: ${snapshot.data[index].doctorResult.experience}",
                                            style: headingStyle.copyWith(
                                                fontSize: 16,
                                                color: Colors.grey,
                                                fontWeight: FontWeight.bold),
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: height * .02,
                                      ),
                                      Row(
                                        // mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          Text(
                                            "${snapshot.data[index].patientHistory}",
                                            style: headingStyle.copyWith(
                                                fontSize: 16,
                                                color: Colors.grey,
                                                fontWeight: FontWeight.bold),
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: height * .02,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              AppRoutes.push(
                                                  context,
                                                  PrescriptionDetail(
                                                    prescriptionResult:
                                                        snapshot.data[index],
                                                  ));
                                            },
                                            child: CustomButton(
                                              width: width * .8,
                                              height: height * .06,
                                              color: mainColor,
                                              title: "detail",
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ));
                        },
                      );
                    }
                  } else {
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
