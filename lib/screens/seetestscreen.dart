import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_absolute_path/flutter_absolute_path.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:medical_report/API/api.dart';
import 'package:medical_report/API/basehelper.dart';
import 'package:medical_report/model/investigationlist.dart';
import 'package:medical_report/model/investigationmodel.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/route.dart';
import 'package:medical_report/widgets/customappbar.dart';
import 'package:medical_report/widgets/photoview.dart';
import 'package:multi_image_picker/multi_image_picker.dart';
import 'package:medical_report/utils/custombutton.dart';

class SeeTestScreen extends StatefulWidget {
  var appointmentId, patientId, investigationId;
  SeeTestScreen(
      {@required this.appointmentId,
      @required this.investigationId,
      @required this.patientId});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _UploadTestScreen();
  }
}

class _UploadTestScreen extends State<SeeTestScreen> {
  var width, height;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // BaseHelper().getTests(context,widget.investigationId,  widget.appointmentId);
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
        title: "",
        pop: true,
      ),
      body: Container(
        width: width,
        height: height,
        padding: EdgeInsets.all(width * .03),
        child: FutureBuilder<List<InvestigationImage>>(
          future: BaseHelper()
              .getTests(context, widget.investigationId, widget.appointmentId),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return Column(
                children: [
                  Container(
                    width: width,
                    padding: EdgeInsets.all(width * .02),
                    child: GridView.builder(
                      shrinkWrap: true,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: height * .01,
                        crossAxisSpacing: height * .01,
                        childAspectRatio: 0.88,
                      ),
                      physics: BouncingScrollPhysics(),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                            onTap: () {
                              AppRoutes.push(context, ImageView(
                                image: "${API.API_URL}${snapshot.data[index].path}",
                              ));
                            },
                            child: Container(
                              width: width * .25,
                              height: height * .13,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey[50]),
                                borderRadius:
                                    BorderRadius.circular(width * .03),
                                image: DecorationImage(
                                    image: 
                                    snapshot.data[index].path==null?
                                    
                                    AssetImage("images/stomach1.jpeg"):
                                    NetworkImage("${API.API_URL}${snapshot.data[index].path}")
                                    ,
                                    fit: BoxFit.fill),
                              ),
                            ));
                      },
                      itemCount: snapshot.data.length,
                    ),
                  )
                ],
              );
            } else {
              return Center(
                child: CircularProgressIndicator(),
              );
            }
          },
        ),
      ),
    );
  }
}
