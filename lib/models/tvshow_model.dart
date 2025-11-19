class TvShowModel {
  final int id;
  final String name;
  final String image;
  final String summary;

  TvShowModel({
    required this.id,
    required this.name,
    required this.image,
    required this.summary,
  });

  factory TvShowModel.fromJson(Map<String, dynamic> json) {
    return TvShowModel(
      id: json['id'],
      name: json['name'],
      image: json['image']?['medium'] ?? "",
      summary: json['summary'] ?? "",
    );
  }

  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
        "image": image,
        "summary": summary,
      };

  factory TvShowModel.fromMap(Map<String, dynamic> map) => TvShowModel(
        id: map['id'],
        name: map['name'],
        image: map['image'],
        summary: map['summary'],
      );
}
