class CategoriesUserModel {
  String? name;
  String? image;

  CategoriesUserModel({
    required this.name,
    this.image,
  });
  CategoriesUserModel.fromJson(Map<String, dynamic>? json) {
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
