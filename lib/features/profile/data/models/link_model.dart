class LinkModel {
  final int id;
  final String category;
  final String url;

  LinkModel(this.id, this.category, this.url);

  factory LinkModel.fromJson(Map<String, dynamic> json) {
    return LinkModel(
      json['id'] ?? 0,
      json['socialType'] ?? "",
      json['url'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
  return {
    "socialType": category.trim().toUpperCase(),
    "url": url.trim(),
  };
}
}
