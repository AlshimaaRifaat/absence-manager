import 'package:equatable/equatable.dart';

enum AbsenceType {
  sickness,
  vacation,
}

enum AbsenceStatus {
  requested,
  confirmed,
  rejected,
}

class Absence extends Equatable {
  final int id;
  final int userId;
  final int crewId;
  final AbsenceType type;
  final DateTime startDate;
  final DateTime endDate;
  final String memberNote;
  final String admitterNote;
  final int? admitterId;
  final DateTime createdAt;
  final DateTime? confirmedAt;
  final DateTime? rejectedAt;
  final AbsenceStatus status;

  const Absence({
    required this.id,
    required this.userId,
    required this.crewId,
    required this.type,
    required this.startDate,
    required this.endDate,
    required this.memberNote,
    required this.admitterNote,
    required this.admitterId,
    required this.createdAt,
    this.confirmedAt,
    this.rejectedAt,
    required this.status,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        crewId,
        type,
        startDate,
        endDate,
        memberNote,
        admitterNote,
        admitterId,
        createdAt,
        confirmedAt,
        rejectedAt,
        status,
      ];
}

