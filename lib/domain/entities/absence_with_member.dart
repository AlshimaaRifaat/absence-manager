import 'package:equatable/equatable.dart';
import 'absence.dart';
import 'member.dart';

class AbsenceWithMember extends Equatable {
  final Absence absence;
  final Member member;

  const AbsenceWithMember({
    required this.absence,
    required this.member,
  });

  @override
  List<Object?> get props => [absence, member];
}

