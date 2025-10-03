class OccasionsUserModel {
  String? name;
  String? image;

  OccasionsUserModel({
    required this.name,
    this.image,
  });
  OccasionsUserModel.fromJson(Map<String, dynamic>? json) {
    name = json?["name"];
    image = json?["image"];
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'image': image,
    };
  }
}
