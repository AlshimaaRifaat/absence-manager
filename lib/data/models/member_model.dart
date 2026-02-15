import '../../domain/entities/member.dart';

class MemberModel extends Member {
  const MemberModel({
    required super.id,
    required super.userId,
    required super.crewId,
    required super.name,
    required super.image,
  });

  factory MemberModel.fromJson(Map<String, dynamic> json) {
    return MemberModel(
      id: json['id'] as int,
      userId: json['userId'] as int,
      crewId: json['crewId'] as int,
      name: json['name'] as String,
      image: json['image'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'crewId': crewId,
      'name': name,
      'image': image,
    };
  }
}

