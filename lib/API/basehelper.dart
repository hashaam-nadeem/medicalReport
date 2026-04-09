import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_absolute_path/flutter_absolute_path.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'dart:convert';
import 'package:http_parser/http_parser.dart';
import 'package:medical_report/dashboard/mainscreen.dart';
import 'package:medical_report/model/investigationlist.dart';
import 'package:path/path.dart' as path;
import 'package:medical_report/API/api.dart';
import 'package:medical_report/model/alldepartmentmodel.dart';
import 'package:medical_report/model/alldoctormodel.dart';
import 'package:medical_report/model/appointmentListmodel.dart';
import 'package:medical_report/model/investigationmodel.dart';
import 'package:medical_report/model/prescriptionmodel.dart';
import 'package:medical_report/model/singleton.dart';
import 'package:medical_report/screens/login.dart';
import 'package:medical_report/screens/selection.dart';
import 'package:medical_report/utils/const.dart';
import 'package:medical_report/utils/route.dart';
import 'package:mime/mime.dart';

class BaseHelper {
  chooseImage(bool selectImage) async {
    File _image;
    final picker = ImagePicker();
    final pickedFile = await picker.getImage(
        source: selectImage == true ? ImageSource.gallery : ImageSource.camera,
        maxHeight: 400,
        maxWidth: 400);

    if (pickedFile != null) {
      _image = File(pickedFile.path);
      print(_image);
      return _image;
    } else {
      return null;
      print('No image selected.');
    }
    //                     .then((value) {
    //   print(value.path);
    //   if (value != null) {
    //     return value;
    //   } else {
    //     return null;
    //   }
    // });
    //print('Image file from gallery is $file ');
  }

  Future<dynamic> sendOtp(email, context) async {
    var header = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded"
      // "Authorization": "Bearer ${User.userData.token}",
    };
    var url = "${API.API_URL}${API.sendOtp}";
    print("$url");

    try {
      var body = {
        "email": "$email",
      };
      print("body: $body");
      print("header $header");
      EasyLoading.show();
      final response = await http.post(url, headers: header, body: body);
      var Jsons = json.decode(response.body);
      print("sign up response:$Jsons");
      if (response.statusCode == 200) {
        print("response status code: ${response.statusCode}");

        print(json.decode(response.body));
        // constValues().toast("${Json['message']}", context);
        EasyLoading.dismiss();
        return Jsons;
      } else {
        EasyLoading.dismiss();
        // showAlertDialog(context, "Message");
        return Jsons;
        // constValues().toast("${Json['message']}", context);
      }
    } on SocketException {
      // constValues().toast("${getTranslated(context, "no_internet")}", context);
      EasyLoading.dismiss();
      showAlertDialog(context, "No Internet");
      print('No Internet connection 😑');
    } on HttpException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      EasyLoading.dismiss();
      print("Couldn't find the post 😱");
    } on FormatException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      EasyLoading.dismiss();
      print("Bad response format 👎");
    } catch (value) {
      showAlertDialog(context, "$value");
      // constValues().toast("$value", context);
      EasyLoading.dismiss();
      print(value);
    }
  }

  Future<dynamic> sendForgotOtp(email, context) async {
    var header = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded"
      // "Authorization": "Bearer ${User.userData.token}",
    };
    var url = "${API.API_URL}${API.forgotPassword}";
    print("$url");

    try {
      var body = {
        "email": "$email",
      };
      print("body: $body");
      print("header $header");
      EasyLoading.show();
      final response = await http.post(url, headers: header, body: body);
      var Jsons = json.decode(response.body);
      print("sign up response:$Jsons");
      if (response.statusCode == 200) {
        print("response status code: ${response.statusCode}");

        print(json.decode(response.body));
        // constValues().toast("${Json['message']}", context);
        EasyLoading.dismiss();
        return Jsons;
      } else {
        EasyLoading.dismiss();
        // showAlertDialog(context, "Message");
        return Jsons;
        // constValues().toast("${Json['message']}", context);
      }
    } on SocketException {
      // constValues().toast("${getTranslated(context, "no_internet")}", context);
      EasyLoading.dismiss();
      showAlertDialog(context, "No Internet");
      print('No Internet connection 😑');
    } on HttpException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      EasyLoading.dismiss();
      print("Couldn't find the post 😱");
    } on FormatException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      EasyLoading.dismiss();
      print("Bad response format 👎");
    } catch (value) {
      showAlertDialog(context, "$value");
      // constValues().toast("$value", context);
      EasyLoading.dismiss();
      print(value);
    }
  }

  Future<dynamic> verifyForgotOtp(email, otp, password, context) async {
    var header = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded"
      // "Authorization": "Bearer ${User.userData.token}",
    };
    var url = "${API.API_URL}${API.forgotVerify}";
    print("$url");

    try {
      var body = {"email": "$email", "code": "$otp", "password": "$password"};
      print("body: $body");
      print("header $header");
      EasyLoading.show();
      final response = await http.post(url, headers: header, body: body);
      var Jsons = json.decode(response.body);
      print("sign up response:$Jsons");
      if (response.statusCode == 200) {
        print("response status code: ${response.statusCode}");

        print(json.decode(response.body));
        // constValues().toast("${Json['message']}", context);
        EasyLoading.dismiss();
        return Jsons;
      } else {
        EasyLoading.dismiss();
        // showAlertDialog(context, "Message");
        return Jsons;
        // constValues().toast("${Json['message']}", context);
      }
    } on SocketException {
      // constValues().toast("${getTranslated(context, "no_internet")}", context);
      EasyLoading.dismiss();
      showAlertDialog(context, "No Internet");
      print('No Internet connection 😑');
    } on HttpException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      EasyLoading.dismiss();
      print("Couldn't find the post 😱");
    } on FormatException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      EasyLoading.dismiss();
      print("Bad response format 👎");
    } catch (value) {
      showAlertDialog(context, "$value");
      // constValues().toast("$value", context);
      EasyLoading.dismiss();
      print(value);
    }
  }

  Future<dynamic> verifyOtp(
      name, email, phone, password, gender, otp, age, address, context) async {
    var header = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded"
      // "Authorization": "Bearer ${User.userData.token}",
    };
    var url = "${API.API_URL}${API.verifyOtp}";
    print("$url");

    try {
      var body = {
        "password": "$password",
        "name": "$name",
        "gender": "$gender",
        "email": "$email",
        "otp_code": "$otp",
        "contact_number": "$phone",
        "address": "$address",
        "age": "$age",
      };
      print("body: $body");
      print("header $header");
      EasyLoading.show();
      final response = await http.post(url, headers: header, body: body);
      var Json = json.decode(response.body);
      print("sign up response:$Json");
      print("status code: ${response.statusCode}");
      if (response.statusCode == 200) {
        print("response status code: ${response.statusCode}");

        print(json.decode(response.body));
        // constValues().toast("${Json['message']}", context);
        EasyLoading.dismiss();
        return Json;
      } else {
        EasyLoading.dismiss();
        return Json;
        showAlertDialog(context, "${Json['message']}");
        // constValues().toast("${Json['message']}", context);
      }
    } on SocketException {
      // constValues().toast("${getTranslated(context, "no_internet")}", context);
      EasyLoading.dismiss();
      showAlertDialog(context, "No Internet");
      print('No Internet connection 😑');
    } on HttpException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      EasyLoading.dismiss();
      print("Couldn't find the post 😱");
    } on FormatException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      EasyLoading.dismiss();
      print("Bad response format 👎");
    } catch (value) {
      showAlertDialog(context, "$value");
      // constValues().toast("$value", context);
      EasyLoading.dismiss();
      print(value);
    }
  }

  Future<dynamic> login(email, password, context) async {
    var header = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded"
      // "Authorization": "Bearer ${User.userData.token}",
    };
    var url = "${API.API_URL}${API.login}";
    print("$url");

    try {
      var body = {"email": "$email", "password": "$password"};
      print("body: $body");
      print("header $header");
      EasyLoading.show();
      final response = await http.post(url, headers: header, body: body);
      var Json = json.decode(response.body);
      print("sign up response:$Json");
      if (response.statusCode == 200) {
        print("response status code: ${response.statusCode}");

        print(json.decode(response.body));
        // constValues().toast("${Json['message']}", context);
        EasyLoading.dismiss();
        return Json;
      } else {
        EasyLoading.dismiss();
        showAlertDialog(context, "${Json['message']}");
        // constValues().toast("${Json['message']}", context);
      }
    } on SocketException {
      // constValues().toast("${getTranslated(context, "no_internet")}", context);
      EasyLoading.dismiss();
      showAlertDialog(context, "No Internet");
      print('No Internet connection 😑');
    } on HttpException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      EasyLoading.dismiss();
      print("Couldn't find the post 😱");
    } on FormatException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      EasyLoading.dismiss();
      print("Bad response format 👎");
    } catch (value) {
      showAlertDialog(context, "$value");
      // constValues().toast("$value", context);
      EasyLoading.dismiss();
      print(value);
    }
  }

  Future<List<DepartmentResult>> allDepartments(context) async {
    var header = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded",
      "Authorization": "Bearer ${User.userData.token}",
    };
    var url = "${API.API_URL}${API.department}";
    print("$url");

    try {
      var body;
      // {"email": "$email", "password": "$password"};
      // print("body: $body");
      print("header $header");
      AllDepartment allDepartment = AllDepartment();
      // EasyLoading.show();
      final response = await http.post(url, headers: header, body: body);
      var Json = json.decode(response.body);
      print("All Department Result response:$Json");

      if (response.statusCode == 200) {
        print("response status code: ${response.statusCode}");
        allDepartment = AllDepartment.fromJson(Json);
        return allDepartment.result;
        print(json.decode(response.body));
        // constValues().toast("${Json['message']}", context);
        // EasyLoading.dismiss();
        return Json;
      } else {
        // EasyLoading.dismiss();
        showAlertDialog(context, "${Json['message']}");
        // constValues().toast("${Json['message']}", context);
      }
    } on SocketException {
      // constValues().toast("${getTranslated(context, "no_internet")}", context);
      // EasyLoading.dismiss();
      showAlertDialog(context, "No Internet");
      print('No Internet connection 😑');
    } on HttpException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      // EasyLoading.dismiss();
      print("Couldn't find the post 😱");
    } on FormatException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      // EasyLoading.dismiss();
      print("Bad response format 👎");
    } catch (value) {
      showAlertDialog(context, "$value");
      // constValues().toast("$value", context);
      // EasyLoading.dismiss();
      print(value);
    }
  }

  Future<List<DoctorResult>> getallDoctors(departmentId, context) async {
    var header = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded",
      "Authorization": "Bearer ${User.userData.token}",
    };
    var url = "${API.API_URL}${API.doctors}";
    print("$url");

    try {
      var body = {"department_id": "$departmentId"};
      // {"email": "$email", "password": "$password"};
      print("body: $body");
      print("header $header");
      AllDoctorsModel allDepartment = AllDoctorsModel();
      // EasyLoading.show();
      final response = await http.post(url, headers: header, body: body);
      var Json = json.decode(response.body);
      print("All Department Result response:$Json");

      if (response.statusCode == 200) {
        print("response status code: ${response.statusCode}");
        allDepartment = AllDoctorsModel.fromJson(Json);
        return allDepartment.result;
        print(json.decode(response.body));
        // constValues().toast("${Json['message']}", context);
        // EasyLoading.dismiss();
        return Json;
      } else {
        // EasyLoading.dismiss();
        showAlertDialog(context, "${Json['message']}");
        // constValues().toast("${Json['message']}", context);
      }
    } on SocketException {
      // constValues().toast("${getTranslated(context, "no_internet")}", context);
      // EasyLoading.dismiss();
      showAlertDialog(context, "No Internet");
      print('No Internet connection 😑');
    } on HttpException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      // EasyLoading.dismiss();
      print("Couldn't find the post 😱");
    } on FormatException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      // EasyLoading.dismiss();
      print("Bad response format 👎");
    } catch (value) {
      showAlertDialog(context, "$value");
      // constValues().toast("$value", context);
      // EasyLoading.dismiss();
      print(value);
    }
  }

  Future<List<DoctorResult>> searchDoctor(search, context) async {
    var header = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded",
      "Authorization": "Bearer ${User.userData.token}",
    };
    var url = "${API.API_URL}${API.searchDoctor}";
    print("$url");

    try {
      var body = {"name": "$search"};
      // {"email": "$email", "password": "$password"};
      print("body: $body");
      print("header $header");
      AllDoctorsModel allDepartment = AllDoctorsModel();
      // EasyLoading.show();
      final response = await http.post(url, headers: header, body: body);
      var Json = json.decode(response.body);
      print("All Department Result response:$Json");

      if (response.statusCode == 200) {
        print("response status code: ${response.statusCode}");
        allDepartment = AllDoctorsModel.fromJson(Json);
        return allDepartment.result;
        print(json.decode(response.body));
        // constValues().toast("${Json['message']}", context);
        // EasyLoading.dismiss();
        return Json;
      } else {
        // EasyLoading.dismiss();
        showAlertDialog(context, "${Json['message']}");
        // constValues().toast("${Json['message']}", context);
      }
    } on SocketException {
      // constValues().toast("${getTranslated(context, "no_internet")}", context);
      // EasyLoading.dismiss();
      showAlertDialog(context, "No Internet");
      print('No Internet connection 😑');
    } on HttpException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      // EasyLoading.dismiss();
      print("Couldn't find the post 😱");
    } on FormatException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      // EasyLoading.dismiss();
      print("Bad response format 👎");
    } catch (value) {
      showAlertDialog(context, "$value");
      // constValues().toast("$value", context);
      // EasyLoading.dismiss();
      print(value);
    }
  }

  Future<dynamic> getdoctorSlots(doctorId, date, context) async {
    var header = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded",
      "Authorization": "Bearer ${User.userData.token}",
    };
    var url = "${API.API_URL}${API.doctorTimeSlot}";
    print("$url");

    try {
      var body = {"doctor_id": "$doctorId", "appointment_date": "$date"};
      // {"email": "$email", "password": "$password"};
      print("body: $body");
      print("header $header");

      EasyLoading.show();
      final response = await http.post(url, headers: header, body: body);
      var Json = json.decode(response.body);
      print("All Department Result response:$Json");

      if (response.statusCode == 200) {
        print("response status code: ${response.statusCode}");
        EasyLoading.dismiss();
        return Json['data'];
        print(json.decode(response.body));
        // constValues().toast("${Json['message']}", context);
        EasyLoading.dismiss();
        return Json;
      } else {
        // EasyLoading.dismiss();
        showAlertDialog(context, "${Json['message']}");
        // constValues().toast("${Json['message']}", context);
      }
    } on SocketException {
      // constValues().toast("${getTranslated(context, "no_internet")}", context);
      EasyLoading.dismiss();
      showAlertDialog(context, "No Internet");
      print('No Internet connection 😑');
    } on HttpException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      EasyLoading.dismiss();
      print("Couldn't find the post 😱");
    } on FormatException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      EasyLoading.dismiss();
      print("Bad response format 👎");
    } catch (value) {
      showAlertDialog(context, "$value");
      // constValues().toast("$value", context);
      EasyLoading.dismiss();
      print(value);
    }
  }

  Future<dynamic> bookAppointment(
      doctorId, departmentId, appointmentDate, time, type, context) async {
    var header = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded",
      "Authorization": "Bearer ${User.userData.token}",
    };
    var url = "${API.API_URL}${API.userAppointment}";
    print("$url");

    try {
      var body = {
        "doctor_id": "$doctorId",
        "department_id": "$departmentId",
        "appointment_date": "$appointmentDate",
        "time": "$time",
        "type": "$type"
      };
      print("body: $body");
      print("header $header");
      EasyLoading.show();
      final response = await http.post(url, headers: header, body: body);
      var Json = json.decode(response.body);
      print("sign up response:$Json");
      if (response.statusCode == 200) {
        print("response status code: ${response.statusCode}");

        print(json.decode(response.body));
        // constValues().toast("${Json['message']}", context);
        EasyLoading.dismiss();
        return Json;
      } else {
        EasyLoading.dismiss();
        showAlertDialog(context, "${Json['message']}");
        // constValues().toast("${Json['message']}", context);
      }
    } on SocketException {
      // constValues().toast("${getTranslated(context, "no_internet")}", context);
      EasyLoading.dismiss();
      showAlertDialog(context, "No Internet");
      print('No Internet connection 😑');
    } on HttpException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      EasyLoading.dismiss();
      print("Couldn't find the post 😱");
    } on FormatException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      EasyLoading.dismiss();
      print("Bad response format 👎");
    } catch (value) {
      showAlertDialog(context, "$value");
      // constValues().toast("$value", context);
      EasyLoading.dismiss();
      print(value);
    }
  }

  Future<List<AppointmentResult>> getallAppointments(context) async {
    var header = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded",
      "Authorization": "Bearer ${User.userData.token}",
    };
    var url = "${API.API_URL}${API.appointmentList}";
    print("$url");

    try {
      var body;
      // {"email": "$email", "password": "$password"};
      // print("body: $body");
      print("header $header");
      AppointmentModel allDepartment = AppointmentModel();
      // EasyLoading.show();
      final response = await http.post(url, headers: header, body: body);
      var Json = json.decode(response.body);
      print("All Department Result response:$Json");

      if (response.statusCode == 200) {
        print("response status code: ${response.statusCode}");
        allDepartment = AppointmentModel.fromJson(Json);
        return allDepartment.result;
        print(json.decode(response.body));
        // constValues().toast("${Json['message']}", context);
        // EasyLoading.dismiss();
        return Json;
      } else {
        // EasyLoading.dismiss();
        showAlertDialog(context, "${Json['message']}");
        // constValues().toast("${Json['message']}", context);
      }
    } on SocketException {
      // constValues().toast("${getTranslated(context, "no_internet")}", context);
      // EasyLoading.dismiss();
      showAlertDialog(context, "No Internet");
      print('No Internet connection 😑');
    } on HttpException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      // EasyLoading.dismiss();
      print("Couldn't find the post 😱");
    } on FormatException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      // EasyLoading.dismiss();
      print("Bad response format 👎");
    } catch (value) {
      showAlertDialog(context, "$value");
      // constValues().toast("$value", context);
      // EasyLoading.dismiss();
      print(value);
    }
  }

  Future<dynamic> getProfile(context) async {
    var header = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded",
      "Authorization": "Bearer ${User.userData.token}",
    };
    var url = "${API.API_URL}${API.userProfile}";
    print("$url");

    try {
      var body;
      // {"email": "$email", "password": "$password"};
      // print("body: $body");
      print("header $header");

      // EasyLoading.show();
      final response = await http.post(url, headers: header, body: body);
      var Json = json.decode(response.body);
      print("All Department Result response:$Json");

      if (response.statusCode == 200) {
        print("response status code: ${response.statusCode}");

        print(json.decode(response.body));
        // constValues().toast("${Json['message']}", context);
        // EasyLoading.dismiss();
        return Json;
      } else {
        // EasyLoading.dismiss();
        AppRoutes.makeFirst(context, LoginScreen());
        // constValues().toast("${Json['message']}", context);
      }
    } on SocketException {
      // constValues().toast("${getTranslated(context, "no_internet")}", context);
      // EasyLoading.dismiss();
      AppRoutes.makeFirst(context, LoginScreen());
      showAlertDialog(context, "No Internet");
      print('No Internet connection 😑');
    } on HttpException catch (error) {
      print(error);
      AppRoutes.makeFirst(context, LoginScreen());
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      // EasyLoading.dismiss();
      print("Couldn't find the post 😱");
    } on FormatException catch (error) {
      print(error);
      AppRoutes.makeFirst(context, LoginScreen());
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      // EasyLoading.dismiss();
      print("Bad response format 👎");
    } catch (value) {
      AppRoutes.makeFirst(context, LoginScreen());
      showAlertDialog(context, "$value");
      // constValues().toast("$value", context);
      // EasyLoading.dismiss();
      print(value);
    }
  }

  Future<List<PrescriptionResult>> getallPrescription(context) async {
    var header = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded",
      // "Authorization": "Bearer ${User.userData.token}",
      "Authorization": "Bearer 6|ga8QDPQbd81n0GOkGFrIagJtXwfabUxbvpWfyMy4",
    };
    var url = "${API.API_URL}${API.prescriptionList}";
    print("$url");

    try {
      var body;
      // {"email": "$email", "password": "$password"};
      // print("body: $body");
      print("header $header");
      PrescriptionModel allDepartment = PrescriptionModel();
      // EasyLoading.show();
      final response = await http.post(url, headers: header, body: body);
      var Json = json.decode(response.body);
      print("All Department Result response:$Json");

      if (response.statusCode == 200) {
        print("response status code: ${response.statusCode}");
        print("json list: ${Json['data']}");
        if (Json['data'] == []) {
          allDepartment = PrescriptionModel();
          return allDepartment.result;
        } else {
          allDepartment = PrescriptionModel.fromJson(Json);
          return allDepartment.result;
        }

        print(json.decode(response.body));
        // constValues().toast("${Json['message']}", context);
        // EasyLoading.dismiss();
        return Json;
      } else {
        // EasyLoading.dismiss();
        showAlertDialog(context, "${Json['message']}");
        // constValues().toast("${Json['message']}", context);
      }
    } on SocketException {
      // constValues().toast("${getTranslated(context, "no_internet")}", context);
      // EasyLoading.dismiss();
      showAlertDialog(context, "No Internet");
      print('No Internet connection 😑');
    } on HttpException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      // EasyLoading.dismiss();
      print("Couldn't find the post 😱");
    } on FormatException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      // EasyLoading.dismiss();
      print("Bad response format 👎");
    } catch (value) {
      showAlertDialog(context, "$value");
      // constValues().toast("$value", context);
      // EasyLoading.dismiss();
      print(value);
    }
  }

  Future<List<InvestigationModelResult>> getInvestigation(
      context, appointmentId) async {
    var header = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded",
      // "Authorization": "Bearer ${User.userData.token}",
      "Authorization": "Bearer ${User.userData.token}",
    };
    var url = "${API.API_URL}${API.getInvestigation}";
    print("$url");

    try {
      var body = {"appointment_id": "$appointmentId"};
      print("body: $body");
      print("header $header");
      InvestigationModel allDepartment = InvestigationModel();
      // EasyLoading.show();
      final response = await http.post(url, headers: header, body: body);
      var Json = json.decode(response.body);
      print("All Department Result response:$Json");

      if (response.statusCode == 200) {
        print("response status code: ${response.statusCode}");
        allDepartment = InvestigationModel.fromJson(Json);
        print("name: ${allDepartment.result[0].investigation.name}");
        return allDepartment.result;
        print(json.decode(response.body));
        // constValues().toast("${Json['message']}", context);
        // EasyLoading.dismiss();
        return Json;
      } else {
        // EasyLoading.dismiss();
        showAlertDialog(context, "${Json['message']}");
        // constValues().toast("${Json['message']}", context);
      }
    } on SocketException {
      // constValues().toast("${getTranslated(context, "no_internet")}", context);
      // EasyLoading.dismiss();
      showAlertDialog(context, "No Internet");
      print('No Internet connection 😑');
    } on HttpException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      // EasyLoading.dismiss();
      print("Couldn't find the post 😱");
    } on FormatException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      // EasyLoading.dismiss();
      print("Bad response format 👎");
    } catch (value) {
      showAlertDialog(context, "$value");
      // constValues().toast("$value", context);
      // EasyLoading.dismiss();
      print(value);
    }
  }

  String getFileName(String _path) {
    return path.basename(_path);
  }

  Future<dynamic> uploadTest(
      images, patientId, appointmentId, investigationId, context) async {
    print("images: $images");
    var header = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded"
      // "Authorization": "Bearer ${User.userData.token}",
    };
    var url = "${API.API_URL}${API.storeInvestigation}";
    print("$url");
    int lengths = 0;
    try {
      print("images: $images");
      var header = {
        "Accept": "application/json",
        "Content-Type": "application/x-www-form-urlencoded"
        // "Authorization": "Bearer ${User.userData.token}",
      };
      var url = "${API.API_URL}${API.storeInvestigation}";
      print("$url");
      int lengths = 0;
      print(images);

      String fileName = images.path.split('/').last;
      print("File Name = $fileName");
      var formData = FormData.fromMap({
        "appointment_id": "$appointmentId",
        "investigation_id": "$investigationId",
        "patient_id": "$patientId",
        "image": await MultipartFile.fromFile(
          images.path,
          filename: fileName,
        ),
      });
      // for (int i = 0; i < images.length; i++) {
      //   var path = await FlutterAbsolutePath.getAbsolutePath(images[i].path);
      //   formData.files.addAll([
      //     MapEntry("files", await MultipartFile.fromFile(path, filename: path))
      //   ]);
      //   lengths++;
      //   print("length: ${formData.files[i].value.filename}");
      // }

      print("length: $lengths");
      print("image length: ${images.length}");
      var dio = Dio();
      print("form data: ${formData.files}");
      EasyLoading.show();
      dio.options.headers["Authorization"] = "Bearer ${User.userData.token}";
      dio.post("$url", data: formData).then((response) {
        print("DSadsafsadasfdsa" + response.toString());
        Response res = response;
        EasyLoading.dismiss();
        print("status code: ${res.statusCode}");
        if (res.statusCode == 200) {
          if (response.data['status'] == false) {
            // AppRoutes.makeFirst(context, MainScreen());
            showAlertDialog(context, "${response.data['message']}");
            return true;
          } else {
            showAlertDialog(context, "${response.data['message']}");
          }
          // print(" dfsfdsfdstgfds" + response.data.toString());
        } else if (res.statusCode == 422) {
          showAlertDialog(context, "${response.data['message']}");
          // print(" dfsfdsfdstgfds" + response.data.toString());
        } else {
          showAlertDialog(context, "${response.data['message']}");
        }
      }).catchError((value) {
        EasyLoading.dismiss();
        print(" errorrrrrrr" + "${value.response}");
        showAlertDialog(context, "${value.response}");
      });
    } on SocketException {
      // constValues().toast("${getTranslated(context, "no_internet")}", context);
      EasyLoading.dismiss();
      showAlertDialog(context, "No Internet");
      print('No Internet connection 😑');
    } on HttpException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      EasyLoading.dismiss();
      print("Couldn't find the post 😱");
    } on FormatException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      EasyLoading.dismiss();
      print("Bad response format 👎");
    } catch (value) {
      showAlertDialog(context, "$value");
      // constValues().toast("$value", context);
      EasyLoading.dismiss();
      print(value);
    }
  }

  Future<List<InvestigationImage>> getTests(
      context, investigationId, appointmentId) async {
    var header = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded",
      // "Authorization": "Bearer ${User.userData.token}",
      "Authorization": "Bearer ${User.userData.token}",
    };
    var url = "${API.API_URL}${API.listInvestigation}";
    print("$url");

    try {
      var body = {
        "appointment_id": "$appointmentId",
        "investigation_id": "$investigationId"
      };
      print("body: $body");
      print("header $header");
      InvestigationListModel allDepartment = InvestigationListModel();
      // EasyLoading.show();
      final response = await http.post(url, headers: header, body: body);
      var Jsons = json.decode(response.body);
      print("All response:$Jsons");

      if (response.statusCode == 200) {
        print("response status code: ${response.statusCode}");
        print("abcd: ${Jsons['message']}");
        allDepartment = InvestigationListModel.fromJson(Jsons);
        // print("name: ${allDepartment.result[0].investigation.name}");
        return allDepartment.result;
        print(json.decode(response.body));
        // constValues().toast("${Json['message']}", context);
        // EasyLoading.dismiss();
        // return Json;
      } else {
        // EasyLoading.dismiss();
        showAlertDialog(context, "${Jsons['message']}");
        // constValues().toast("${Json['message']}", context);
      }
    } on SocketException {
      // constValues().toast("${getTranslated(context, "no_internet")}", context);
      // EasyLoading.dismiss();
      showAlertDialog(context, "No Internet");
      print('No Internet connection 😑');
    } on HttpException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      // EasyLoading.dismiss();
      print("Couldn't find the post 😱");
    } on FormatException catch (error) {
      print(error);
      showAlertDialog(context, "$error");
      // constValues().toast("$error", context);
      // EasyLoading.dismiss();
      print("Bad response format 👎");
    } catch (value) {
      showAlertDialog(context, "$value");
      // constValues().toast("$value", context);
      // EasyLoading.dismiss();
      print(value);
    }
  }
}
