import 'package:medical_report/model/alldepartmentmodel.dart';
import 'package:medical_report/model/alldoctormodel.dart';
import 'package:medical_report/model/appointmentListmodel.dart';
import 'package:medical_report/model/userdetailmodel.dart';

class PrescriptionModel {
  final bool withError;
  final String shortMessage;
  final List<PrescriptionResult> result;

  PrescriptionModel({
    this.withError,
    this.result,
    this.shortMessage,
  });

  factory PrescriptionModel.fromJson(Map<String, dynamic> json) {
    return PrescriptionModel(
      withError: json['error'],
      shortMessage: json['message'],
      result: (json['data'] as List)
          .map((e) => PrescriptionResult.fromJson(e))
          .toList(),
    );
  }
}

class PrescriptionResult {
  var id, patientHistory;
  DepartmentResult departmentResult;
  DoctorResult doctorResult;
  UserResult userResult;
  AppointmentResult appointmentResult;
  List<MedicinesResult> medicineResult;
  List<InvestigationResult> investigationResult;
  List<DiagnoseResult> diagnosticResult;
  PrescriptionResult(
      {this.id,
      this.appointmentResult,
      this.patientHistory,
      this.departmentResult,
      this.medicineResult,
      this.investigationResult,
      this.diagnosticResult,
      this.doctorResult,
      this.userResult});
  factory PrescriptionResult.fromJson(Map<String, dynamic> json) {
    return PrescriptionResult(
      medicineResult: json['medicines'] == []
          ? null
          : (json['medicines'] as List)
              .map((e) => MedicinesResult.fromJson(e))
              .toList(),
      investigationResult: json['investigations'] == []
          ? null
          : (json['investigations'] as List)
              .map((e) => InvestigationResult.fromJson(e))
              .toList(),
      diagnosticResult: json['diagnoses'] == []
          ? null
          : (json['diagnoses'] as List)
              .map((e) => DiagnoseResult.fromJson(e))
              .toList(),
      // departmentResult: DepartmentResult.fromJson(json['department']) ?? null,
      doctorResult:
          json['doctor'] == null ? null : DoctorResult.fromJson(json['doctor']),
      userResult: json['patient'] == null
          ? null
          : UserResult.fromJson(json['patient']) ?? null,
      appointmentResult: json['appointment'] == null
          ? null
          : AppointmentResult.fromJson(json['appointment']) ?? null,
      id: json['id'] ?? "",
      patientHistory: json['patient_history'] ?? "",
    );
  }
}

class MedicinesResult {
  var id, otpId, diagnosticId;
  Medicines medicines;
  Instructions instructions;
  MedicinesResult(
      {this.id,
      this.diagnosticId,
      this.instructions,
      this.medicines,
      this.otpId});
  factory MedicinesResult.fromJson(Map<String, dynamic> json) {
    return MedicinesResult(
      medicines: Medicines.fromJson(json['medicine']) ?? null,
      instructions: Instructions.fromJson(json['instruction']) ?? null,
      id: json['id'] ?? "",
      otpId: json['opd_id'] ?? "",
      diagnosticId: json['dignostic_id'] ?? "",
    );
  }
}

class Medicines {
  var id, name;
  Medicines({this.id, this.name});
  factory Medicines.fromJson(Map<String, dynamic> json) {
    return Medicines(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
    );
  }
}

class Instructions {
  var id, name;
  Instructions({this.id, this.name});
  factory Instructions.fromJson(Map<String, dynamic> json) {
    return Instructions(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
    );
  }
}

class InvestigationResult {
  var id, otpId, diagnosticId;
  Investigation investigation;
  InvestigationResult(
      {this.id, this.diagnosticId, this.investigation, this.otpId});
  factory InvestigationResult.fromJson(Map<String, dynamic> json) {
    return InvestigationResult(
      investigation: Investigation.fromJson(json['investigation']) ?? null,
      id: json['id'] ?? "",
      otpId: json['opd_id'] ?? "",
      diagnosticId: json['dignostic_id'] ?? "",
    );
  }
}

class Investigation {
  InvestigationType investigationType;
  var id, name;
  Investigation({this.id, this.investigationType, this.name});
  factory Investigation.fromJson(Map<String, dynamic> json) {
    return Investigation(
      investigationType:
          InvestigationType.fromJson(json['investigation_type']) ?? null,
      id: json['id'] ?? "",
      name: json['name'] ?? "",
    );
  }
}

class InvestigationType {
  var id, name;
  InvestigationType({this.id, this.name});
  factory InvestigationType.fromJson(Map<String, dynamic> json) {
    return InvestigationType(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
    );
  }
}

class DiagnoseResult {
  var id, otpId, diagnosticId;
  Diagnose diagnose;
  DiagnoseResult({this.id, this.diagnosticId, this.diagnose, this.otpId});
  factory DiagnoseResult.fromJson(Map<String, dynamic> json) {
    return DiagnoseResult(
      diagnose: Diagnose.fromJson(json['diagnose']) ?? null,
      id: json['id'] ?? "",
      otpId: json['opd_id'] ?? "",
      diagnosticId: json['dignostic_id'] ?? "",
    );
  }
}

class Diagnose {
  var id, name;
  Diagnose({this.id, this.name});
  factory Diagnose.fromJson(Map<String, dynamic> json) {
    return Diagnose(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
    );
  }
}
