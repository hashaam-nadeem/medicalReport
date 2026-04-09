import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medical_report/model/prescriptionmodel.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/textstyle.dart';
import 'package:medical_report/widgets/customappbar.dart';

class MedicineWidget extends StatefulWidget {
  PrescriptionResult prescriptionResult;
  MedicineWidget({@required this.prescriptionResult});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _dataa();
  }
}

class _dataa extends State<MedicineWidget> {
  var width, height;
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Scaffold(
      // backgroundColor: mainColor,
      body: Container(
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
                    Row(
                      // mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "${widget.prescriptionResult.medicineResult[index].medicines.name}: ",
                          style: headingStyle.copyWith(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "${widget.prescriptionResult.medicineResult[index].instructions.name}",
                          style: headingStyle.copyWith(
                            fontSize: 18,
                          ),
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
                          "History: ${widget.prescriptionResult.patientHistory}",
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
                  ],
                ),
              ),
            );
          },
          itemCount: widget.prescriptionResult.medicineResult.length,
        ),
      ),
    );
    ;
  }
}
