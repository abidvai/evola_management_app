
class SignupCompletedModel {
  final Information? information;
  final WorkDetails? workDetails;
  final String? photo;
  final String? coverPhoto;

  SignupCompletedModel({
    this.information,
    this.workDetails,
    this.photo,
    this.coverPhoto,
  });

  SignupCompletedModel copyWith({
    Information? information,
    WorkDetails? workDetails,
    String? photo,
    String? coverPhoto,
  }) =>
      SignupCompletedModel(
        information: information ?? this.information,
        workDetails: workDetails ?? this.workDetails,
        photo: photo ?? this.photo,
        coverPhoto: coverPhoto ?? this.coverPhoto,
      );

  factory SignupCompletedModel.fromJson(Map<String, dynamic> json) => SignupCompletedModel(
    information: json["information"] == null ? null : Information.fromJson(json["information"]),
    workDetails: json["work_details"] == null ? null : WorkDetails.fromJson(json["work_details"]),
    photo: json["photo"],
    coverPhoto: json["cover_photo"],
  );

  Map<String, dynamic> toJson() => {
    "information": information?.toJson(),
    "work_details": workDetails?.toJson(),
    "photo": photo,
    "cover_photo": coverPhoto,
  };
}

class Information {
  final int? id;
  final int? user;
  final String? name;
  final String? description;

  Information({
    this.id,
    this.user,
    this.name,
    this.description,
  });

  Information copyWith({
    int? id,
    int? user,
    String? name,
    String? description,
  }) =>
      Information(
        id: id ?? this.id,
        user: user ?? this.user,
        name: name ?? this.name,
        description: description ?? this.description,
      );

  factory Information.fromJson(Map<String, dynamic> json) => Information(
    id: json["id"],
    user: json["user"],
    name: json["name"],
    description: json["description"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user": user,
    "name": name,
    "description": description,
  };
}

class WorkDetails {
  final int? id;
  final int? user;
  final int? category;
  final String? experience;
  final List<Certification>? certifications;

  WorkDetails({
    this.id,
    this.user,
    this.category,
    this.experience,
    this.certifications,
  });

  WorkDetails copyWith({
    int? id,
    int? user,
    int? category,
    String? experience,
    List<Certification>? certifications,
  }) =>
      WorkDetails(
        id: id ?? this.id,
        user: user ?? this.user,
        category: category ?? this.category,
        experience: experience ?? this.experience,
        certifications: certifications ?? this.certifications,
      );

  factory WorkDetails.fromJson(Map<String, dynamic> json) => WorkDetails(
    id: json["id"],
    user: json["user"],
    category: json["category"],
    experience: json["experience"],
    certifications: json["certifications"] == null ? [] : List<Certification>.from(json["certifications"]!.map((x) => Certification.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user": user,
    "category": category,
    "experience": experience,
    "certifications": certifications == null ? [] : List<dynamic>.from(certifications!.map((x) => x.toJson())),
  };
}

class Certification {
  final int? id;
  final int? work;
  final String? attachment;

  Certification({
    this.id,
    this.work,
    this.attachment,
  });

  Certification copyWith({
    int? id,
    int? work,
    String? attachment,
  }) =>
      Certification(
        id: id ?? this.id,
        work: work ?? this.work,
        attachment: attachment ?? this.attachment,
      );

  factory Certification.fromJson(Map<String, dynamic> json) => Certification(
    id: json["id"],
    work: json["work"],
    attachment: json["attachment"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "work": work,
    "attachment": attachment,
  };
}
