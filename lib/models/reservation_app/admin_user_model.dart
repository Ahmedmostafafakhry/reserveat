class AdminUserModel {
  String? name;
  String? email;
  String? phone;
  String? uId;
  List<dynamic>? images;
  String? cover;
  String? hours;
  String? describtion;
  String? type;
  bool? isemailverifaied;
  String? minCharges;
  String? urllocation;

  AdminUserModel({
    required this.name,
    required this.images,
    this.email,
    required this.phone,
    this.uId,
    required this.isemailverifaied,
    this.cover,
    this.hours,
    this.describtion,
    this.type,
    this.minCharges,
    this.urllocation,
  });

  AdminUserModel.fromJson(Map<String, dynamic>? json) {
    email = json?["email"];
    name = json?["name"];
    phone = json?["phone"];
    uId = json?["uId"];
    isemailverifaied = json?["isEmailverifaied"];
    images = json?["images"];
    cover = json?["cover"];
    hours = json?["hours"];
    describtion = json?["describtion"];
    type = json?["type"];
    minCharges = json?["minCharges"];
    urllocation = json?["urllocation"];
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'uId': uId,
      'isEmailverifaied': isemailverifaied,
      'images': images,
      'cover': cover,
      'hours': hours,
      'describtion': describtion,
      'type': type,
      'minCharges': minCharges,
      'urllocation': urllocation,
    };
  }
}
