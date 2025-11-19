class TvModel {
  final int id;
  final String name;
  final String? image;
  final String? summary;

  TvModel({
    required this.id,
    required this.name,
    this.image,
    this.summary,
  });

  factory TvModel.fromJson(Map<String, dynamic> json) {
    return TvModel(
      id: json["id"],
      name: json["name"] ?? "",
      image: json["image"]?["medium"] ??
          json["image"]?["original"] ??
          "",
      summary: json["summary"] ?? "",
    );
  }
}
