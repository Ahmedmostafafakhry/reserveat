class ReserveUserModel {
  String? name;
  String? email;
  String? phone;
  String? uId;

  String? cover;
  String? DateOfBirth;
  bool? isemailverifaied;

  ReserveUserModel({
    required this.name,
    this.email,
    required this.phone,
    required this.uId,
    required this.isemailverifaied,
    this.cover,
    this.DateOfBirth,
  });

  ReserveUserModel.fromJson(Map<String, dynamic>? json) {
    email = json?["email"];
    name = json?["name"];
    phone = json?["phone"];
    uId = json?["uId"];
    isemailverifaied = json?["isEmailverifaied"];

    cover = json?["cover"];
    DateOfBirth = json?["DateOfBirth"];
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'uId': uId,
      'isEmailverifaied': isemailverifaied,
      'cover': cover,
      'DateOfBirth': DateOfBirth,
    };
  }
}
