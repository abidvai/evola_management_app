
class BoostPlanModel {
  final int id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String title;
  final String price;
  final int duration;
  final String description;
  final int priorityScore;
  final bool active;

  BoostPlanModel({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.title,
    required this.price,
    required this.duration,
    required this.description,
    required this.priorityScore,
    required this.active,
  });

  BoostPlanModel copyWith({
    int? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? title,
    String? price,
    int? duration,
    String? description,
    int? priorityScore,
    bool? active,
  }) =>
      BoostPlanModel(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        title: title ?? this.title,
        price: price ?? this.price,
        duration: duration ?? this.duration,
        description: description ?? this.description,
        priorityScore: priorityScore ?? this.priorityScore,
        active: active ?? this.active,
      );

  factory BoostPlanModel.fromJson(Map<String, dynamic> json) => BoostPlanModel(
    id: json["id"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    title: json["title"],
    price: json["price"],
    duration: json["duration"],
    description: json["description"],
    priorityScore: json["priority_score"],
    active: json["active"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "title": title,
    "price": price,
    "duration": duration,
    "description": description,
    "priority_score": priorityScore,
    "active": active,
  };
}
