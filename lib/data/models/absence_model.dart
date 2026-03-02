import '../../domain/entities/absence.dart';

class AbsenceModel extends Absence {
  const AbsenceModel({
    required super.id,
    required super.userId,
    required super.crewId,
    required super.type,
    required super.startDate,
    required super.endDate,
    required super.memberNote,
    required super.admitterNote,
    required super.admitterId,
    required super.createdAt,
    super.confirmedAt,
    super.rejectedAt,
    required super.status,
  });

  factory AbsenceModel.fromJson(Map<String, dynamic> json) {
    final startDate = DateTime.parse(json['startDate'] as String);
    final endDate = DateTime.parse(json['endDate'] as String);
    final createdAt = DateTime.parse(json['createdAt'] as String);
    final confirmedAt = json['confirmedAt'] != null
        ? DateTime.parse(json['confirmedAt'] as String)
        : null;
    final rejectedAt = json['rejectedAt'] != null
        ? DateTime.parse(json['rejectedAt'] as String)
        : null;

    AbsenceStatus status;
    if (rejectedAt != null) {
      status = AbsenceStatus.rejected;
    } else if (confirmedAt != null) {
      status = AbsenceStatus.confirmed;
    } else {
      status = AbsenceStatus.requested;
    }

    AbsenceType type;
    switch (json['type'] as String) {
      case 'sickness':
        type = AbsenceType.sickness;
        break;
      case 'vacation':
        type = AbsenceType.vacation;
        break;
      default:
        type = AbsenceType.vacation;
    }

    return AbsenceModel(
      id: json['id'] as int,
      userId: json['userId'] as int,
      crewId: json['crewId'] as int,
      type: type,
      startDate: startDate,
      endDate: endDate,
      memberNote: json['memberNote'] as String? ?? '',
      admitterNote: json['admitterNote'] as String? ?? '',
      admitterId: json['admitterId'] as int?,
      createdAt: createdAt,
      confirmedAt: confirmedAt,
      rejectedAt: rejectedAt,
      status: status,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'crewId': crewId,
      'type': type == AbsenceType.sickness ? 'sickness' : 'vacation',
      'startDate': startDate.toIso8601String().split('T')[0],
      'endDate': endDate.toIso8601String().split('T')[0],
      'memberNote': memberNote,
      'admitterNote': admitterNote,
      'admitterId': admitterId,
      'createdAt': createdAt.toIso8601String(),
      'confirmedAt': confirmedAt?.toIso8601String(),
      'rejectedAt': rejectedAt?.toIso8601String(),
    };
  }
}

