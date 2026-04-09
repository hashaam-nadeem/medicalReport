import 'investigationmodel.dart';

class InvestigationListModel {
  final bool withError;
  final String shortMessage;
  final List<InvestigationImage> result;

  InvestigationListModel({
    this.withError,
    this.result,
    this.shortMessage,
  });

  factory InvestigationListModel.fromJson(Map<String, dynamic> json) {
    return InvestigationListModel(
      withError: json['error'],
      // shortMessage: json['message'],
      result: (json['message'] as List)
          .map((e) => InvestigationImage.fromJson(e))
          .toList(),
    );
  }
}

class InvestigationImage {
  var id, patientId, appointmentId, path;
  InvestigationImage({this.id, this.appointmentId, this.patientId, this.path});
  factory InvestigationImage.fromJson(Map<String, dynamic> json) {
    return InvestigationImage(
      id: json['id'] ?? "",
      patientId: json['patient_id'] ?? "",
      appointmentId: json['appointment_id'] ?? "",
      path: json['path'] ?? "",
    );
  }
}
