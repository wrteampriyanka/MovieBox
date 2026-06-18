class MovieItem {
  final String name;
  final String assetpath;
  final String information;
  String? detalis;
  MovieItem({
    required this.name,
    required this.assetpath,
    required this.information,
    this.detalis,
  });
  factory MovieItem.fromjson(Map<String, dynamic> json) {
    return MovieItem(
      name: json["name"] ?? "",
      information: json["information"] ?? "",
      assetpath: json["assetpath"] ?? "",
      detalis: json["detalis"],
    );
  }

  Map<String, dynamic> tojson() {
    return {
      'name': name,
      'infromation': information,
      'assetpath': assetpath,
      'detalis': detalis,
    };
  }

  @override
  bool operator ==(Object other) {
    return other is MovieItem && other.name == name;
  }

  @override
  int get hashCode => name.hashCode;
}
