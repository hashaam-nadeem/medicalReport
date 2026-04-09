import 'package:flutter/material.dart';
import 'package:medical_report/utils/route.dart';
import 'package:medical_report/widgets/customappbar.dart';
import 'package:photo_view/photo_view.dart';

class ImageView extends StatefulWidget
{
  var image;
  ImageView({@required this.image});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _PhotoView();
  }
  
}
class _PhotoView extends State<ImageView>{
  var width,height;
  @override
  Widget build(BuildContext context) {
     width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Scaffold(
      //   appBar: RegistrationAppBar(
      //   context: context,
      //   notification: false,
      //   height: height * .12,
      //   title: "",
      //   pop: true,
      // ),
      body: Container(
        width: width,
        height: height,
        child: Stack(
          children: [
            PhotoView(imageProvider: NetworkImage(widget.image)),
                Align(
              alignment: Alignment.topLeft
          ,
          child: Padding(
            padding: EdgeInsets.only(
              left:width*.03,
              top:height*.06
            ),
            child: GestureDetector(
              onTap: ()
              {
                AppRoutes.pop(context);
              },
              child: Icon(Icons.close,
              size: height*.04,
              color: Colors.white,),
            ),
          ),
            ),
      
          ],
        ),
      
    
      ),
    
    );
  }

}