import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:medical_report/widgets/chatcard.dart';
import 'package:medical_report/widgets/customappbar.dart';
import 'package:medical_report/widgets/notificationcard.dart';

class NotificationScreen extends StatefulWidget
{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _Appointments();
  }
  
}
class _Appointments extends State<NotificationScreen>{
  var width,height;
  @override
  Widget build(BuildContext context) {
     width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Scaffold(
       appBar: RegistrationAppBar(
        context: context,
        height: height*.1,
        notification: true,
        title: "Notifications",
        pop: true,
      ),
      body: Container(
        width: width,
        height: height,
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(itemBuilder: (context,int index)
              {
                return NotificationCard(
                  index: index,
                );
              }),
            ),
          ],
        ),
      )
    );
  }

}