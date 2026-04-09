

import 'package:medical_report/model/alldepartmentmodel.dart';
import 'package:medical_report/model/userdetailmodel.dart';

import 'alldoctormodel.dart';

class User {
  // singleton
  static final User _singleton = User._internal();
  factory User() => _singleton;
  User._internal();
  static User get userData => _singleton;
  var homeLat = 25.2854;
  var homeLong = 51.5310;
  bool start = false;
  var token;
  UserResult userResult;
  DepartmentResult departmentResult;
  DoctorResult doctorResult;
}
