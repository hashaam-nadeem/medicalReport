// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:medical_report/screens/login.dart';
// import 'package:medical_report/screens/sendotp.dart';
// import 'package:medical_report/screens/signup.dart';
// import 'package:medical_report/utils/colors.dart';
// import 'package:medical_report/utils/route.dart';
// import 'package:medical_report/utils/textstyle.dart';

// class Selection extends StatefulWidget {
//   @override
//   State<StatefulWidget> createState() {
//     // TODO: implement createState
//     return _selection();
//   }
// }

// class _selection extends State<Selection> {
//   var width, height;
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     width = MediaQuery.of(context).size.width;
//     height = MediaQuery.of(context).size.height;
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Container(
//         width: width,
//         height: height,
//         // padding: EdgeInsets.all(width * .03),
//         child: Stack(
//           children: [
//             SizedBox(
//               height: height * .03,
//             ),
//             Align(
//               alignment: Alignment.topCenter,
//               child: Container(
//                 width: width,
//                 height: height * .2,
//                 decoration: BoxDecoration(
//                     // borderRadius: BorderRadius.only(
//                     //   bottomLeft: Radius.circular(width * .03),
//                     //   bottomRight: Radius.circular(width * .03),
//                     // ),
//                     color: lightmainColor.withOpacity(0.4)),
//                 padding: EdgeInsets.all(width * .03),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     SizedBox(
//                       height: height*.03,
//                     ),
//                     Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Image.asset("images/logos.png",
//                               width: width*.8,
//                               color: Colors.white,
//                               height: height*.08,
//                               fit: BoxFit.fill,
//                               )
//                             ],
//                           ),
//                   ],
//                 ),
//                 // child: Column(
//                 //   children: [
//                 //     SizedBox(
//                 //       height: height * .03,
//                 //     ),
//                 //     Row(
//                 //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 //       children: [
//                 //         Icon(
//                 //           Icons.arrow_back_ios,
//                 //           color: mainColor,
//                 //         ),
//                 //         Icon(
//                 //           Icons.notifications,
//                 //           color: mainColor,
//                 //         )
//                 //       ],
//                 //     ),
//                 //   ],
//                 // ),
//               ),
//             ),
//             Align(
//               alignment: Alignment.bottomCenter,
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Container(
//                     margin: EdgeInsets.only(top: height * .05),
//                     width: width,
//                     height: height * .84,
//                     decoration: BoxDecoration(
//                         borderRadius: BorderRadius.only(
//                           topLeft:Radius.circular(width*.12),
//                           topRight:Radius.circular(width*.12),
//                         ),
//                         color: mainColor,
//                         boxShadow: [
//                           BoxShadow(
//                               color: Colors.grey,
//                               spreadRadius: 0.2,
//                               blurRadius: 0.3)
//                         ]),
//                     padding: EdgeInsets.all(width * .03),
//                     child: Column(
//                       children: [
//                         SizedBox(
//                           height: height * .05,
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Container(
//                               width: width * .7,
//                               height: height * .2,
//                               decoration: BoxDecoration(
//                                   shape: BoxShape.circle, color: lightmainColor.withOpacity(0.3)),
//                               child: Center(
//                                 child: Container(
//                                   width: width * .65,
//                                   height: height * .165,
//                                   decoration: BoxDecoration(
//                                       shape: BoxShape.circle, color: lightmainColor.withOpacity(0.4)),
//                                   child: Center(
//                                     child: Container(
//                                       width: width * .6,
//                                       height: height * .13,
//                                       decoration: BoxDecoration(
//                                           shape: BoxShape.circle,
//                                           color: lightmainColor.withOpacity(0.6)),
//                                       child: Center(
//                                           child: Image.asset(
//                                         "images/logout.png",
//                                         width: width * .3,
//                                         height: height * .08,
//                                         color: Colors.white,
//                                       )),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         SizedBox(
//                           height: height * .1,
//                         ),
//                         // Row(
//                         //   mainAxisAlignment: MainAxisAlignment.center,
//                         //   children: [
//                         //     Text("Login",
//                         //     style: headingStyle.copyWith(
//                         //       fontSize:height*.05,
//                         //       color:Colors.white
//                         //     ),
//                         //     )
//                         //   ],
//                         // ),
//                         SizedBox(
//                           height: height * .05,
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             InkWell(
//                               onTap: () {
//                                 AppRoutes.push(context, LoginScreen());
//                               },
//                               splashColor: Colors.white,
//                               child: Container(
//                                 width: width * .7,
//                                 height: height * .08,
//                                 decoration: BoxDecoration(
//                                     borderRadius:
//                                         BorderRadius.circular(width * .02),
//                                     color: lightmainColor),
//                                 child: Center(
//                                     child: Text(
//                                   "Login",
//                                   style: headingStyle.copyWith(
//                                       fontSize: height * .03, color: mainColor),
//                                 )),
//                               ),
//                             ),
//                           ],
//                         ),
//                         SizedBox(
//                           height: height * .05,
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             InkWell(
//                               onTap: () {
//                                 AppRoutes.push(
//                                     context,
//                                     SendOtp(
//                                         // screen: 0,
//                                         ));
//                               },
//                               splashColor: Colors.white,
//                               child: Container(
//                                 width: width * .7,
//                                 height: height * .08,
//                                 decoration: BoxDecoration(
//                                     borderRadius:
//                                         BorderRadius.circular(width * .02),
//                                     color: lightmainColor),
//                                 child: Center(
//                                     child: Text(
//                                   "Sign-Up",
//                                   style: headingStyle.copyWith(
//                                       fontSize: height * .03, color: mainColor),
//                                 )),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
