class ResrvationModel {
  String? customername;
  String? resturantname;
  String? size;
  String? time;
  String? addsomthing;
  String? occasion;
  String? customerId;
  String? adminId;
  String? reservationUid;
  String? phone;
  String? resturantImage;
  bool? table1;
  bool? table2;
  bool? table3;
  bool? table4;
  bool? table5;
  bool? table6;
  bool? table7;
  bool? table8;
  bool? colorTable1;
  bool? colorTable2;
  bool? colorTable3;
  bool? colorTable4;
  bool? colorTable5;
  bool? colorTable6;
  bool? colorTable7;
  bool? colorTable8;

  ResrvationModel({
    this.colorTable1,
    this.colorTable2,
    this.colorTable3,
    this.colorTable4,
    this.colorTable5,
    this.colorTable6,
    this.colorTable7,
    this.colorTable8,
    required this.customername,
    required this.resturantname,
    this.size,
    required this.time,
    required this.addsomthing,
    required this.occasion,
    required this.customerId,
    required this.adminId,
    required this.reservationUid,
    required this.phone,
    required this.resturantImage,
    required this.table1,
    required this.table2,
    required this.table3,
    required this.table4,
    required this.table5,
    required this.table6,
    required this.table7,
    required this.table8,
  });

  ResrvationModel.fromJson(Map<String, dynamic>? json) {
    customername = json?["customername"];
    resturantname = json?["resturantname"];

    size = json?["size"];
    time = json?["time"];
    addsomthing = json?["addsomthing"];
    occasion = json?["occasion"];
    customerId = json?["customerId"];
    adminId = json?["adminId"];
    reservationUid = json?["reservationUid"];
    phone = json?["phone"];
    resturantImage = json?["resturantImage"];
    table1 = json?["table1"];
    table2 = json?["table2"];
    table3 = json?["table3"];
    table4 = json?["table4"];
    table5 = json?["table5"];
    table6 = json?["table6"];
    table7 = json?["table7"];
    table8 = json?["table8"];
    colorTable1 = json?["colorTable1"];
    colorTable2 = json?["colorTable2"];
    colorTable3 = json?["colorTable3"];
    colorTable4 = json?["colorTable4"];
    colorTable5 = json?["colorTable5"];
    colorTable6 = json?["colorTable6"];
    colorTable7 = json?["colorTable7"];
    colorTable8 = json?["colorTable8"];
  }

  Map<String, dynamic> toMap() {
    return {
      'colorTable1': colorTable1,
      'colorTable2': colorTable2,
      'colorTable3': colorTable3,
      'colorTable4': colorTable4,
      'colorTable5': colorTable5,
      'colorTable6': colorTable6,
      'colorTable7': colorTable7,
      'colorTable8': colorTable8,
      'customername': customername,
      'resturantname': resturantname,
      'time': time,
      'addsomthing': addsomthing,
      'occasion': occasion,
      'customerId': customerId,
      'adminId': adminId,
      'reservationUid': reservationUid,
      'phone': phone,
      'size': size,
      'resturantImage': resturantImage,
      'table1': table1,
      'table2': table2,
      'table3': table3,
      'table4': table4,
      'table5': table5,
      'table6': table6,
      'table7': table7,
      'table8': table8,
    };
  }
}
