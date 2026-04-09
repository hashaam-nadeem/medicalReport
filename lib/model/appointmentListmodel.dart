import 'package:medical_report/model/alldepartmentmodel.dart';
import 'package:medical_report/model/alldoctormodel.dart';
import 'package:medical_report/model/userdetailmodel.dart';

class AppointmentModel {
  final bool withError;
  final String shortMessage;
  final List<AppointmentResult> result;

  AppointmentModel({
    this.withError,
    this.result,
    this.shortMessage,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      withError: json['error'],
      shortMessage: json['message'],
      result: (json['data'] as List)
          .map((e) => AppointmentResult.fromJson(e))
          .toList(),
    );
  }
}

class AppointmentResult {
  var id, time, type, date, confirm;
  DepartmentResult departmentResult;
  DoctorResult doctorResult;
  UserResult userResult;
  AppointmentResult(
      {this.id,
      this.confirm,
      this.date,
      this.departmentResult,
      this.doctorResult,
      this.time,
      this.type,
      this.userResult});
  factory AppointmentResult.fromJson(Map<String, dynamic> json) {
    return AppointmentResult(
      departmentResult: json['department'] == null
          ? null
          : DepartmentResult.fromJson(json['department']) ?? null,
      doctorResult: json['doctor'] == null
          ? null
          : DoctorResult.fromJson(json['doctor']) ?? null,
      userResult: json['patient'] == null
          ? null
          : UserResult.fromJson(json['patient']) ?? null,
      id: json['id'] ?? "",
      time: json['time'] ?? "",
      date: json['appointment_date'] ?? "",
      type: json['type'] ?? "",
      confirm: json['confirm'] ?? "",
    );
  }
}
