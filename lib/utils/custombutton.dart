import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medical_report/utils/textstyle.dart';

import 'colors.dart';


class CustomButton extends StatefulWidget {
  var width, height, title;
  Color color;
  CustomButton({@required this.color, this.height, this.title, this.width});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return custom();
  }
}

class custom extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Card(
      color: widget.color,
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(MediaQuery.of(context).size.width * .05),
      ),
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
            borderRadius:
                BorderRadius.circular(MediaQuery.of(context).size.width * .05),
            color: widget.color,
            border: Border.all(color: mainColor)),
        child: Center(
          child: Text(
            "${widget.title}",
            style: headingStyle.copyWith(
                color: Colors.white, fontWeight: FontWeight.w300),
          ),
        ),
      ),
    );
  }
}
