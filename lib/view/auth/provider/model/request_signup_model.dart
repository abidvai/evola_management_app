import 'dart:io';

class SellerProfileCompleteRequest {
  String? userType;
  String? teamSize;
  File? photo;
  File? coverPhoto;
  Information? information;
  WorkDetails? workDetails;
  List<File>? attachments;

  SellerProfileCompleteRequest({
    this.userType,
    this.teamSize,
    this.photo,
    this.coverPhoto,
    this.information,
    this.workDetails,
    this.attachments,
  });

  factory SellerProfileCompleteRequest.fromJson(Map<String, dynamic> json) {
    return SellerProfileCompleteRequest(
      userType: json['user_type'],
      teamSize: json['team_size'],
      photo: json['photo'],
      coverPhoto: json['cover_photo'],
      information: json['information'] != null
          ? Information.fromJson(json['information'])
          : null,
      workDetails: json['work_details'] != null
          ? WorkDetails.fromJson(json['work_details'])
          : null,
      attachments: (json['attachments'] != null)
          ? List<File>.from(json['attachments'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_type': userType,
      'team_size': teamSize,
      'photo': photo,
      'cover_photo': coverPhoto,
      'information': information?.toJson(),
      'work_details': workDetails?.toJson(),
      'attachments': attachments,
    };
  }
}

class Information {
  String? name;
  String? description;

  Information({this.name, this.description});

  factory Information.fromJson(Map<String, dynamic> json) {
    return Information(
      name: json['name'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
    };
  }
}

class WorkDetails {
  int? category;
  String? experience;

  WorkDetails({this.category, this.experience});

  factory WorkDetails.fromJson(Map<String, dynamic> json) {
    return WorkDetails(
      category: json['category'],
      experience: json['experience'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'category': category,
      'experience': experience,
    };
  }
}
