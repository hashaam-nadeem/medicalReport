import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:medical_report/API/basehelper.dart';
import 'package:medical_report/model/alldepartmentmodel.dart';
import 'package:medical_report/model/singleton.dart';
import 'package:medical_report/screens/alldoctors.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/route.dart';
import 'package:medical_report/utils/textstyle.dart';
import 'package:medical_report/widgets/customappbar.dart';

class AllDepartments extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _AllCategories();
  }
}

class _AllCategories extends State<AllDepartments> {
  var width, height;
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: RegistrationAppBar(
        notification: false,
        context: context,
        height: height * .1,
        title: "All Departments",
        pop: true,
      ),
      body: Container(
          width: width,
          padding: EdgeInsets.all(width * .02),
          // height: height,
          child: Column(
            children: [
              // SizedBox(
              //   height: height*.02,
              // ),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   children: [
              //     Container(
              //       width: width * .9,
              //       margin: EdgeInsets.only(bottom: height * .01),
              //       height: height * .06,
              //       decoration: BoxDecoration(
              //           borderRadius:
              //               BorderRadius.circular(width * .02),
              //           color: Colors.white,
              //           boxShadow: [
              //             BoxShadow(
              //                 color: Colors.grey,
              //                 spreadRadius: 0.3,
              //                 blurRadius: 0.5)
              //           ]),
              //       padding: EdgeInsets.only(left: width * .02),
              //       child: TextField(
              //         decoration: InputDecoration(
              //           border: InputBorder.none,
              //           prefixIcon:
              //               Icon(Icons.search, color: Colors.grey),
              //           hintText: "Type here....",
              //         ),
              //       ),
              //     )
              //   ],
              // ),

              SizedBox(
                height: height * .02,
              ),
              Container(
                width: width,
                height: height * .65,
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
                        return GridView.builder(
                          physics: BouncingScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: snapshot.data.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: width * .04,
                                  crossAxisSpacing: width * .04,
                                  childAspectRatio: 1.2),
                          // Generate 100 widgets that display their index in the List.
                          itemBuilder: (BuildContext context, int index) {
                            return GestureDetector(
                              onTap: () async {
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
                                width: width * .2,
                                height: MediaQuery.of(context).size.height * .1,
                                decoration: BoxDecoration(
                                    //borderRadius: BorderRadius.circular(12),
                                    color: Colors.white,
                                    borderRadius:
                                        BorderRadius.circular(width * .04),
                                    // border: Border.all(color: gr,width: 1),
                                    // shape: BoxShape.circle,
                                    image: DecorationImage(
                                        colorFilter: new ColorFilter.mode(
                                            Colors.black.withOpacity(0.2),
                                            BlendMode.darken),
                                        image:
                                            AssetImage("images/department.png"),
                                        fit: BoxFit.fill)),
                                child: Center(
                                  child: Text(
                                    "${snapshot.data[index].name}",
                                    maxLines: 2,
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                    style: headingStyle.copyWith(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white),
                                  ),
                                ),
                              ),
                            );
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
              ),
            ],
          )),
    );
  }
}
