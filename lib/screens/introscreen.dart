import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:intro_views_flutter/Models/page_view_model.dart';
import 'package:intro_views_flutter/intro_views_flutter.dart';
import 'package:medical_report/screens/selection.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/route.dart';

class IntroScreen extends StatefulWidget
{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return App();
  }
  
}
class App extends State<IntroScreen> {
  var width,height;
  //making list of pages needed to pass in IntroViewsFlutter constructor.
  final pages = [
    PageViewModel(
        pageColor: lightmainColor,
        // iconImageAssetPath: 'assets/air-hostess.png',
        // bubble: Image.asset('images/mental.jpeg'),
        body: Text(""
          // 'Haselfree  booking  of  flight  tickets  with  full  refund  on  cancelation',
        ),
        title: Text(""
          // 'Flights',
        ),
        titleTextStyle: TextStyle(fontFamily: 'MyFont', color: Colors.white),
        bodyTextStyle: TextStyle(fontFamily: 'MyFont', color: Colors.white),
        mainImage: Image.asset(
          'images/intro1.png',
          height:1500,
          width: 500.0,
          fit: BoxFit.fill,
          // alignment: Alignment.center,
        )),
   PageViewModel(
        pageColor: lightmainColor,
        // iconImageAssetPath: 'assets/air-hostess.png',
     
        body: Text(""
          // 'Haselfree  booking  of  flight  tickets  with  full  refund  on  cancelation',
        ),
        title: Text(""
          // 'Flights',
        ),
        titleTextStyle: TextStyle(fontFamily: 'MyFont', color: Colors.white),
        bodyTextStyle: TextStyle(fontFamily: 'MyFont', color: Colors.white),
        mainImage: Image.asset(
           'images/intro2.png',
          height:1500,
          width: 500.0,
          fit: BoxFit.fill,
          // alignment: Alignment.center,
        )),
    PageViewModel(
        pageColor: lightmainColor,
        // iconImageAssetPath: 'assets/air-hostess.png',
      
        body: Text(""
          // 'Haselfree  booking  of  flight  tickets  with  full  refund  on  cancelation',
        ),
        title: Text(""
          // 'Flights',
        ),
        titleTextStyle: TextStyle(fontFamily: 'MyFont', color: Colors.white),
        bodyTextStyle: TextStyle(fontFamily: 'MyFont', color: Colors.white),
        mainImage: Image.asset(
          'images/intro3.png',
          height:1500,
          width: 500.0,
          fit: BoxFit.fill,
          // alignment: Alignment.center,
        )),
  
  ];

  @override
  Widget build(BuildContext context) {
     width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    return Builder(
        builder: (context) => IntroViewsFlutter(
          pages,
          showNextButton: true,
          showBackButton: true,
          onTapDoneButton: () {
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //     builder: (context) => HomePage(),
            //   ), //MaterialPageRoute
            // );
          },
          pageButtonTextStyles: TextStyle(
            color: Colors.white,
            fontSize: 18.0,
          ),
        ), //IntroViewsFlutter
      ); //Material App
  }
}
