
class CategoryListModel {
  final int? id;
  final String? title;
  final String? slug;
  final String? logo;

  CategoryListModel({
    this.id,
    this.title,
    this.slug,
    this.logo,
  });

  CategoryListModel copyWith({
    int? id,
    String? title,
    String? slug,
    String? logo,
  }) =>
      CategoryListModel(
        id: id ?? this.id,
        title: title ?? this.title,
        slug: slug ?? this.slug,
        logo: logo ?? this.logo,
      );

  factory CategoryListModel.fromJson(Map<String, dynamic> json) => CategoryListModel(
    id: json["id"],
    title: json["title"],
    slug: json["slug"],
    logo: json["logo"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "slug": slug,
    "logo": logo,
  };
}
