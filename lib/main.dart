import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:medical_report/screens/splash.dart';
import 'package:medical_report/utils/colors.dart';

void dialogBox() {
  EasyLoading.instance
    ..backgroundColor = Colors.transparent
    ..progressColor = mainColor
    ..loadingStyle = EasyLoadingStyle.custom
    ..radius = 10
    ..textColor = mainColor
    ..indicatorColor = mainColor
    ..dismissOnTap = false
    ..indicatorType = EasyLoadingIndicatorType.circle
    ..indicatorSize = 60
    ..maskType = EasyLoadingMaskType.black;
}
void main() async {
    dialogBox();
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
   await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // title: '',
      debugShowCheckedModeBanner: false,
       builder: EasyLoading.init(),
          theme: ThemeData(
            fontFamily: "cream",
            
            primaryColor: mainColor,
            accentColor: secondaryColor,
            // visualDensity: VisualDensity.adaptivePlatformDensity,
          ),
          home: Splash(
            // navigatorKey: navigatorKey,
          ),
    );
  }
}

