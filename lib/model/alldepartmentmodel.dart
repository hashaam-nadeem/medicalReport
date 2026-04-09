class AllDepartment {
  final bool withError;
  final String shortMessage;
  final List<DepartmentResult> result;

  AllDepartment({
    this.withError,
    this.result,
    this.shortMessage,
  });

  factory AllDepartment.fromJson(Map<String, dynamic> json) {
    return AllDepartment(
      withError: json['error'],
      shortMessage: json['message'],
      result:
          (json['data'] as List).map((e) => DepartmentResult.fromJson(e)).toList(),
    );
  }
}

class DepartmentResult {
  var id,name,active;
  DepartmentResult({this.id, this.name,this.active});
  factory DepartmentResult.fromJson(Map<String, dynamic> json) {
    return DepartmentResult(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
      active: json['active'] ?? "",
      // adminId: json['admin_id'] ?? 0,
    );
  }
}
