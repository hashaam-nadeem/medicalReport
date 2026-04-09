class UserDataModel {
  final UserResult result;

  UserDataModel({
    this.result,
  });

  factory UserDataModel.fromJson(Map<String, dynamic> json) {
    return UserDataModel(
      result: UserResult.fromJson(json),
    );
  }
}

class UserResult {
  var id;
  var name;
  var email;
  var phone,address,token,ephId,verified,age,gender;



  UserResult({this.id, this.address,this.age,this.email,this.ephId,this.gender,this.name
  
  ,this.phone,this.token,this.verified});

  factory UserResult.fromJson(Map<String, dynamic> json) {
    return UserResult(
     
      id: json['id'],
      name: json['name'],
      email: json['email'] ?? "",
      phone: json['contact_number'] ?? "",
        ephId: json['eph_id'],
      age: json['age'],
      address: json['address'] ?? "",
      verified: json['varified'] ?? "",
      token: json['token'] ?? "",
    );
  }
}

class Documents {
  int id;
  String idFront;
  String idBack;
  String passport;
  var licence;

  Documents({this.id, this.idBack, this.idFront, this.licence, this.passport});

  factory Documents.fromJson(Map<String, dynamic> json) {
    return Documents(
      id: json['id'],
      idFront: json['qf'] ?? null,
      idBack: json['qb'] ?? null,
      passport: json['pf'] ?? null,
      licence: json['df'] ?? null,
    );
  }
}
