import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medical_report/utils/textstyle.dart';


class CustomTextField extends StatefulWidget {
  var width, height, title;
  bool keyboardTypenumeric, number;
  bool pass = false;
  TextEditingController controller = TextEditingController();
  CustomTextField(
      {@required this.height,
      @required this.number,
      @required this.keyboardTypenumeric,
      @required this.pass,
      this.controller,
      this.title,
      this.width});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return custom();
  }
}

class custom extends State<CustomTextField> {
  bool show = false;
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      width: widget.width,
      height: widget.width * .17,
      decoration: BoxDecoration(
        // borderRadius:
        //     BorderRadius.circular(MediaQuery.of(context).size.width * .05),
        // border: Border.all(color: Colors.white),
        // color: Colors.white,
      ),
      // padding: ,
      child: TextField(
        controller: widget.controller,
        keyboardType: widget.keyboardTypenumeric == true
            ? TextInputType.number
            : TextInputType.text,
        // maxLength: widget.number == true ? 8 : 40,
        style: labelTextStyle.copyWith(
            // color: secondaryColor,
            fontSize: 16,
            color: Colors.black,
            fontWeight: FontWeight.normal),
        obscureText: widget.pass == true
            ? show == false
                ? true
                : false
            : false,
        decoration: InputDecoration(
            // border: InputBorder.none,
            // contentPadding: EdgeInsets.all(widget.width * .03),
            counterText: "",
            hintText: "${widget.title}",
            suffixIcon: widget.pass == true
                ? GestureDetector(
                    onTap: () {
                      setState(() {
                        show = !show;
                      });
                    },
                    child: Icon(
                      show == false ? Icons.visibility_off : Icons.visibility,
                      size: 20,
                    ),
                  )
                : Container(
                    height: 1,
                    width: 1,
                  ),
            // labelText: "${widget.title}",
            hintStyle: labelTextStyle.copyWith(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.normal)),
      ),
    );
  }
}
