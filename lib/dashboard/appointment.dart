import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:medical_report/API/basehelper.dart';
import 'package:medical_report/model/appointmentListmodel.dart';
import 'package:medical_report/screens/pastappointment.dart';
import 'package:medical_report/screens/upcomingAppointment.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/textstyle.dart';
import 'package:medical_report/widgets/customappbar.dart';

class Appointments extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _Appointments();
  }
}

class _Appointments extends State<Appointments> {
  var width, height;
  bool upcoming ;
  List<AppointmentResult> appointment=[];
  List<AppointmentResult> SavedNotifications = [

  ];
  DateTime currentDate=DateTime.now();
// filterNotification() {
//   print("Daaaa: ${currentDate.year}-${currentDate.month}-${currentDate.day}");
//     setState(() {
//       appointment =
//           SavedNotifications.where((element) => "${element.date}" == "${currentDate.year}-${currentDate.month}-${currentDate.day}").toList();
//     });
//   }
  filterPastNotification() {
  print("Daaaa: ${currentDate.year}-${currentDate.month}-${currentDate.day}");
    setState(() {
      appointment =
          SavedNotifications.where((element) => "${element.date}" != "${currentDate.year}-${currentDate.month}-${currentDate.day}").toList();
    });
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchNotifications();
   
  }
  fetchNotifications() async {
    await  BaseHelper().getallAppointments(context).then((value) {
      print(value.length);
      print("notification length: ${value.length}");
      setState(() {
        appointment = value;
        SavedNotifications = appointment;
      });
      
    });
  }
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Scaffold(
        appBar: RegistrationAppBar(
          pop: false,
          height: height * .1,
           notification: false,
          title: "Appointment",
          context: context,
        ),
        body: Container(
          width: width,
          height: height,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: width,
                    height: height * .15,
                    decoration: BoxDecoration(
                      color: mainColor,
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(width * .09),
                          bottomRight: Radius.circular(width * .09)),
                    ),
                    padding: EdgeInsets.all(width * .04),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: width * .81,
                              height: height * .07,
                              decoration: BoxDecoration(
                                  color: mainColor,
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(width * .02)),
                                  border: Border.all(
                                      color: upcoming == false
                                          ? Colors.white
                                          : lightmainColor)),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          setState(() {
                                            upcoming = true;
                                          });
                                       fetchNotifications();
                                        },
                                        splashColor: Colors.white,
                                        child: Container(
                                          width: width * .4,
                                          height: height * .06,
                                          decoration: BoxDecoration(
                                            color: upcoming == true
                                                ? Colors.white
                                                : mainColor,
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(width * .02)),
                                          ),
                                          child: Center(
                                            child: Text(
                                              "Upcoming",
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.center,
                                              style: headingStyle.copyWith(
                                                  fontSize: 16,
                                                  color: upcoming == true
                                                      ? mainColor
                                                      : Colors.white,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                        ),
                                      ),
                                      InkWell(
                                        onTap: () {
                                          setState(() {
                                            upcoming = false;
                                          });
                                          filterPastNotification();
                                          //  fetchNotifications();
                                          
                                        },
                                        splashColor: Colors.white,
                                        child: Container(
                                          width: width * .4,
                                          height: height * .06,
                                          decoration: BoxDecoration(
                                            color: upcoming == false
                                                ? Colors.white
                                                : mainColor,
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(width * .02)),
                                          ),
                                          child: Center(
                                            child: Text(
                                              "Past",
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.center,
                                              style: headingStyle.copyWith(
                                                  fontSize: 16,
                                                  color: upcoming == false
                                                      ? mainColor
                                                      : Colors.white,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Expanded(
                child: ListView.builder(
                            itemBuilder: (context, int index) {
                          return upcoming == true
                              ? UpcomingApointment(
                                  appointmentResult: appointment[index],
                                )
                              : PastAppointment(
                                  appointmentResult: appointment[index],
                                );
                        },
                        itemCount: appointment.length,
                        )
                      ),
            ],
          ),
        ));
  }
}
