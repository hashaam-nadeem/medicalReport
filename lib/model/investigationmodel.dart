import 'package:medical_report/model/alldepartmentmodel.dart';
import 'package:medical_report/model/alldoctormodel.dart';
import 'package:medical_report/model/userdetailmodel.dart';

class InvestigationModel {
  final bool withError;
  final String shortMessage;
  final List<InvestigationModelResult> result;

  InvestigationModel({
    this.withError,
    this.result,
    this.shortMessage,
  });

  factory InvestigationModel.fromJson(Map<String, dynamic> json) {
    return InvestigationModel(
      withError: json['error'],
      shortMessage: json['message'],
      result: (json['data'] as List)
          .map((e) => InvestigationModelResult.fromJson(e))
          .toList(),
    );
  }
}

class InvestigationModelResult {
  var id, opdId,doctorId,appointmentId,patientId, date;
  Investigation investigation;
  var path;
  InvestigationModelResult(
      {this.id,
      this.path,
      this.investigation,
      this.appointmentId,this.date,this.doctorId,this.opdId,this.patientId
      });
  factory InvestigationModelResult.fromJson(Map<String, dynamic> json) {
    return InvestigationModelResult(
      investigation: json['investigation'] == null
          ? null
          : Investigation.fromJson(json['investigation']) ?? null,
      
      id: json['id'] ?? "",
      path: json['path']??"",
      patientId: json['patient_id'] ?? "",
      date: json['created_at'] ?? "",
      appointmentId: json['appointment_id'] ?? "",
      opdId: json['opd_id'] ?? "",
      doctorId: json['doctor_id'] ?? "",
    );
  }
}


class Investigation {
  var id,name,type;
  Investigation({this.id, 
 this.name,this.type
  });
  factory Investigation.fromJson(Map<String, dynamic> json) {
    return Investigation(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
      type: json['investigation_type_id'] ?? "",
    
    );
  }
}