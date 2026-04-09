class AllDoctorsModel {
  final bool withError;
  final String shortMessage;
  final List<DoctorResult> result;

  AllDoctorsModel({
    this.withError,
    this.result,
    this.shortMessage,
  });

  factory AllDoctorsModel.fromJson(Map<String, dynamic> json) {
    return AllDoctorsModel(
      withError: json['error'],
      shortMessage: json['message'],
      result:
          (json['data'] as List).map((e) => DoctorResult.fromJson(e)).toList(),
    );
  }
}

class DoctorResult {
  var id,name,email,phone,departmentId,about,experience;
  DoctorResult({this.id, 
  this.phone,this.email,this.about,this.departmentId,this.experience,this.name
  });
  factory DoctorResult.fromJson(Map<String, dynamic> json) {
    return DoctorResult(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
      email: json['email'] ?? "",
      phone: json['phone'] ?? "",
      departmentId: json['department_id'] ?? "",
      experience: json['experiance_in_years'] ?? "",
      about: json['about'] ?? "",
    );
  }
}
