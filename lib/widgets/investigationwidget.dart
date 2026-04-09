import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medical_report/API/basehelper.dart';
import 'package:medical_report/model/investigationmodel.dart';
import 'package:medical_report/model/prescriptionmodel.dart';
import 'package:medical_report/screens/seetestscreen.dart';
import 'package:medical_report/screens/uploadtestscreen.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/custombutton.dart';
import 'package:medical_report/utils/route.dart';
import 'package:medical_report/utils/textstyle.dart';
import 'package:medical_report/widgets/customappbar.dart';

class InvestigationWidget extends StatefulWidget {
  PrescriptionResult prescriptionResult;
  InvestigationWidget({@required this.prescriptionResult});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _dataa();
  }
}

class _dataa extends State<InvestigationWidget> {
  var width, height;
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Scaffold(
      // backgroundColor: mainColor,
      body: FutureBuilder<List<InvestigationModelResult>>(
        future: BaseHelper().getInvestigation(
            context, widget.prescriptionResult.appointmentResult.id),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return Container(
              width: width,
              height: height,
              child: ListView.builder(
                itemBuilder: (context, int index) {
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(width * .04),
                    ),
                    elevation: 4,
                    child: Container(
                      width: width * .9,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(width * .04),
                        color: Colors.white,
                      ),
                      // height: height*,
                      padding: EdgeInsets.all(width * .03),
                      child: Column(
                        children: [
                          SizedBox(
                            height: height * .02,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                "${DateTime.parse(snapshot.data[index].date.toString()).day}/${DateTime.parse(snapshot.data[index].date.toString()).month}/${DateTime.parse(snapshot.data[index].date.toString()).year}",
                                style: headingStyle.copyWith(
                                    fontSize: 16,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.bold),
                              )
                            ],
                          ),
                          Row(
                            // mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                "Test Name: ${snapshot.data[index].investigation.name}",
                                style: headingStyle.copyWith(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: height * .02,
                          ),
                          
             
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                                  GestureDetector(
                                onTap: () {
                                  AppRoutes.push(
                                      context,
                                      SeeTestScreen(
                                        patientId:
                                            snapshot.data[index].patientId,
                                        appointmentId:
                                            snapshot.data[index].appointmentId,
                                        investigationId: snapshot
                                            .data[index].investigation.id,
                                      ));
                                },
                                child: CustomButton(
                                  width: width * .4,
                                  height: height * .06,
                                  color: mainColor,
                                  title: "See Test",
                                ),
                              ),
                          
                              GestureDetector(
                                onTap: () {
                                  AppRoutes.push(
                                      context,
                                      UploadTestScreen(
                                        patientId:
                                            snapshot.data[index].patientId,
                                        appointmentId:
                                            snapshot.data[index].appointmentId,
                                        investigationId: snapshot
                                            .data[index].investigation.id,
                                      ));
                                },
                                child: CustomButton(
                                  width: width * .4,
                                  height: height * .06,
                                  color: mainColor,
                                  title: "Upload Test",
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
              ),
            );
          } else {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
        },
      ),
    );
  }
}
