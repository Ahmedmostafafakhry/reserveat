class FavoriteUserModel {
  String? id;

  String? name;

  String? cover;
  bool? isFavorite;

  FavoriteUserModel({
    this.id,
    required this.name,
    required this.cover,
    this.isFavorite = false,
  });

  FavoriteUserModel.fromJson(Map<String, dynamic>? json) {
    id = json?["id"];
    name = json?["name"];
    isFavorite = json?["isFavorite"];

    cover = json?["cover"];
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'cover': cover,
      'isFavorite': isFavorite,
    };
  }
}
