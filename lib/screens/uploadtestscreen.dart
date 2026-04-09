import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_absolute_path/flutter_absolute_path.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:medical_report/API/basehelper.dart';
import 'package:medical_report/utils/colors.dart';
import 'package:medical_report/utils/const.dart';
import 'package:medical_report/utils/route.dart';
import 'package:medical_report/widgets/customappbar.dart';
import 'package:multi_image_picker/multi_image_picker.dart';
import 'package:medical_report/utils/custombutton.dart';

class UploadTestScreen extends StatefulWidget {
  var appointmentId, patientId, investigationId;
  UploadTestScreen(
      {@required this.appointmentId,
      @required this.investigationId,
      @required this.patientId});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _UploadTestScreen();
  }
}

class _UploadTestScreen extends State<UploadTestScreen> {
  var width, height;
   File file;
  List<Asset> _assetList = List<Asset>();
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
            left: width * .15, bottom: height * .02, right: width * .15),
        child: GestureDetector(
          onTap: () {
           if(file==null)
           {
              showAlertDialog(context, "PLease upload test first");
           }
           else{
              BaseHelper().uploadTest(
                file,
                "${widget.patientId}",
                "${widget.appointmentId}",
                "${widget.investigationId}",
                context).then((value){
                  print("value: $value");
                  if(value==1)
                  {
                    file=null;
                  }
                });
           }
          },
          child: CustomButton(
            width: width * .8,
            height: height * .06,
            color: mainColor,
            title: "Upload Test",
          ),
        ),
      ),
      appBar: RegistrationAppBar(
        context: context,
        notification: false,
        height: height * .1,
        title: "Upload Test",
        pop: true,
      ),
      body: Container(
        width: width,
        height: height,
        padding: EdgeInsets.all(width * .03),
        child: Column(
          children: [
            Row(
               mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    _showModal();
                  },
                  child: Container(
                    width: width * .7,
                    height: height * .15,
                    decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.all(Radius.circular(width * .03)),
                        color: Colors.grey[350]),
                    child: Center(
                      child: Icon(
                        Icons.add,
                        size: height * .04,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: height * .1),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                file==null?
                Container()
                :
                Container(
                                  // margin: EdgeInsets.only(right: width * .03),
                                  width: width * .9,
                                  height: height * .4,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(width*.04),
                                    image: DecorationImage(
                                        image: FileImage(file),
                                        fit: BoxFit.fill),
                                  ),
                                ),
              ],),
            // file.length == 0
            //     ? Container(
            //         height: 3,
            //       )
            //     :
                //  Container(
                //     width: width,
                //     height: height * .2,
                //     margin: EdgeInsets.only(left: width * .04),
                //     child: ListView.builder(
                //       scrollDirection: Axis.horizontal,
                //       itemBuilder: (context, int index) {
                //         return Container(
                //           width: width * .25,
                //           height: height * .12,
                //           child: Stack(
                //             children: [
                //               Align(
                //                 alignment: Alignment.center,
                //                 child: Container(
                //                   margin: EdgeInsets.only(right: width * .03),
                //                   width: width * .25,
                //                   height: height * .11,
                //                   decoration: BoxDecoration(
                //                     image: DecorationImage(
                //                         image: FileImage(file[index]),
                //                         fit: BoxFit.fill),
                //                   ),
                //                 ),
                //               ),
                //               Align(
                //                 alignment: Alignment.topRight,
                //                 child: GestureDetector(
                //                     onTap: () {
                //                       setState(() {
                //                         // file.removeAt(index);
                //                         // _assetList
                //                         //     .removeAt(index);
                //                       });
                //                     },
                //                     child: Container(
                //                       width: width * .12,
                //                       height: height * .04,
                //                       decoration: BoxDecoration(
                //                           color: Colors.white,
                //                           shape: BoxShape.circle,
                //                           border:
                //                               Border.all(color: Colors.red)),
                //                       child: Center(
                //                         child: Icon(
                //                           Icons.remove,
                //                           size: height * .04,
                //                           color: Colors.red,
                //                         ),
                //                       ),
                //                     )),
                //               ),
                //             ],
                //           ),
                //         );
                //       },
                //       itemCount: file.length,
                //     ),
                //   ),
          
          ],
        ),
      ),
    );
  }

  void _showModal() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height * .4,
            child: Stack(
              children: [
                Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height * .35,
                        decoration: BoxDecoration(
                            color: mainColor,
                            border: Border.all(color: lightGolden),
                            borderRadius:
                                BorderRadius.all(Radius.circular(12))),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 15,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    AppRoutes.pop(context);
                                     BaseHelper()
                                        .chooseImage(true)
                                        .then((value) {
                                      setState(() {
                                        if (value != null) {
                                          file=value;
                                          // file.add(value);
                                        } else {}
                                      });
                                      // print("selectedc images: $value");
                                      // final bytes = Io.File(value.path)
                                      //     .readAsBytesSync();
                                      // final img = base64Encode(bytes);
                                      // setState(() {
                                      //   _img = img;
                                      // });
                                    });
                                    

                                    // APIHELPER().chooseImage(true).then((value) {
                                    //   setState(() {
                                    //     if (value != null) {
                                    //       _imageList.add(value);
                                    //     } else {}
                                    //   });
                                    //   print("selectedc images: $value");
                                    //   // final bytes = Io.File(value.path)
                                    //   //     .readAsBytesSync();
                                    //   // final img = base64Encode(bytes);
                                    //   // setState(() {
                                    //   //   _img = img;
                                    //   // });
                                    // });
                                    // loadAssets();
                                  },
                                  child: Container(
                                    margin: EdgeInsets.only(
                                      top: 10,
                                    ),
                                    width:
                                        MediaQuery.of(context).size.width * .3,
                                    height: MediaQuery.of(context).size.height *
                                        .06,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(color: lightGolden),
                                        color: mainColor),
                                    child: Center(
                                      child: Text("Gallery",
                                          textAlign: TextAlign.center,

                                          //   maxLines: 1,
                                          overflow: TextOverflow.clip,
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 16)),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    AppRoutes.pop(context);
                                    // AppRoutes.pop(context);
                                    BaseHelper()
                                        .chooseImage(false)
                                        .then((value) {
                                      setState(() {
                                        if (value != null) {
                                          file=value;
                                          // file.add(value);
                                        } else {}
                                      });
                                      // print("selectedc images: $value");
                                      // final bytes = Io.File(value.path)
                                      //     .readAsBytesSync();
                                      // final img = base64Encode(bytes);
                                      // setState(() {
                                      //   _img = img;
                                      // });
                                    });
                                  },
                                  child: Container(
                                    margin: EdgeInsets.only(top: 10),
                                    width:
                                        MediaQuery.of(context).size.width * .3,
                                    height: MediaQuery.of(context).size.height *
                                        .06,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(color: lightGolden),
                                        color: mainColor),
                                    child: Center(
                                        child: Text("Camera",
                                            textAlign: TextAlign.center,
                                            //   maxLines: 1,
                                            overflow: TextOverflow.clip,
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 16))),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                          ],
                        ))),
                Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    width: MediaQuery.of(context).size.width * .2,
                    height: MediaQuery.of(context).size.height * .1,
                    decoration:
                        BoxDecoration(shape: BoxShape.circle, color: mainColor),
                    child: Center(
                      child: Icon(
                        FontAwesomeIcons.image,
                        color: mainColor,
                        size: 40,
                      ),
                    ),
                  ),
                ),
              ],
            ));
      },
    );
  }

  // Future<void> loadAssets() async {
  //   List<Asset> resultList = List<Asset>();
  //   var images;
  //   images = "";

  //   try {
  //     await MultiImagePicker.pickImages(
  //       maxImages: 5,
  //       enableCamera: true,
  //       selectedAssets: _assetList,
  //       cupertinoOptions: CupertinoOptions(takePhotoIcon: "Images"),
  //       materialOptions: MaterialOptions(
  //         actionBarColor: "#abcdef",
  //         actionBarTitle: "Zubara",
  //         allViewTitle: "All Photos",
  //         // useDetailsView: true,
  //         selectCircleStrokeColor: "#000000",
  //       ),
  //     ).then((value) async {
  //       setState(() {
  //         resultList = value;
  //       });
  //       // _imageList.clear();
  //       // base64Images.clear();
  //       setState(() {
  //         resultList.forEach((imageAsset) async {
  //           final filePath = await FlutterAbsolutePath.getAbsolutePath(
  //               imageAsset.identifier);
  //           File tempFile = File(filePath);
  //           if (tempFile.existsSync()) {
  //             file.add(tempFile);
  //           }
  //         });
  //         // String img64;dd
  //         // for (int i = 0; i < _imageList.length; i++) {
  //         //   setState(() {
  //         //     final bytes = Io.File(_imageList[i].path).readAsBytesSync();
  //         //     img64 = base64Encode(bytes);
  //         //   });
  //         //   base64Images.add(img64);
  //         //   //base64Images.add(img64);
  //         // }
  //         // for (int i = 0; i < base64Images.length; i++) {
  //         //   if (images == "") {
  //         //     setState(() {
  //         //       images = "${base64Images[i]}";
  //         //     });
  //         //   } else {
  //         //     setState(() {
  //         //       images = "$images,${base64Images[i]}";
  //         //     });
  //         //   }
  //         //   print("base 64 images: ${base64Images[i]}");
  //         // }
  //         // print("comma separated image List: $images,");
  //       });
  //     });
  //   } on Exception catch (e) {
  //     print(e.toString());
  //   }
  //   // If the widget was removed from the tree while the asynchronous platform
  //   // message was in flight, we want to discard the reply rather than calling
  //   // setState to update our non-existent appearance.
  //   if (!mounted) return;

  //   setState(() {
  //     _assetList = resultList;
  //     //  _imageList.clear();
  //     //   _imageList=resultList.cast<File>();
  //   });
  // }

}
