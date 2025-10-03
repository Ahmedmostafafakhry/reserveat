class CommentsUserModel {
  String? comments;
  String? customerName;
  String? image;
  // DateTime? time;

  CommentsUserModel({
    this.comments,
    this.customerName,
    this.image,
    // this.time,

  });
  CommentsUserModel.fromJson(Map<String, dynamic>? json) {
    comments = json?["comments"];
    customerName = json?["customerName"];
    image = json?["image"];
    // time = json?["time"];

  }

  Map<String, dynamic> toMap() {
    return {
      'comments': comments,
      'customerName': customerName,
      'image': image,
      // 'time': time,
    };
  }
}
