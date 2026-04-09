import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medical_report/model/prescriptionmodel.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/route.dart';
import 'package:medical_report/utils/textstyle.dart';
import 'package:medical_report/widgets/customappbar.dart';
import 'package:medical_report/widgets/diagnoseswidget.dart';
import 'package:medical_report/widgets/investigationwidget.dart';
import 'package:medical_report/widgets/medicineWidget.dart';

class PrescriptionDetail extends StatefulWidget {
  PrescriptionResult prescriptionResult;
  PrescriptionDetail({@required this.prescriptionResult});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _dataa();
  }
}

class _dataa extends State<PrescriptionDetail> {
  var width, height;
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          // toolbarHeight: height * .08,
          leading: GestureDetector(
            onTap: () {
              AppRoutes.pop(context);
            },
            child: Padding(
              padding: EdgeInsets.only(top: height * .02, left: width * .03),
              child: Icon(Icons.arrow_back_ios,
                  size: height * .04, color: Colors.white),
            ),
          ),
          elevation: 0,
          // backgroundColor: Colors.white,
          bottom: TabBar(
            tabs: [
              Tab(
                text: "Medicines",
              ),
              Tab(text: "Investigation"),
              Tab(text: "Diagnoses")
            ],
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.only(top: 10),
          child: TabBarView(
            children: [
              MedicineWidget(
                prescriptionResult: widget.prescriptionResult,
              ),
              InvestigationWidget(
                prescriptionResult: widget.prescriptionResult,
              ),
              DiagnosesWidget(
                prescriptionResult: widget.prescriptionResult,
              )
            ],
          ),
        ),
      ),
    );
  }
}
