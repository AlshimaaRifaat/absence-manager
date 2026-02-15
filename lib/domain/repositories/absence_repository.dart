import 'package:dartz/dartz.dart';
import '../entities/absence.dart';
import '../entities/absence_with_member.dart';
import '../../core/error/failures.dart';

abstract class AbsenceRepository {
  Future<Either<Failure, List<AbsenceWithMember>>> getAbsences({
    int page = 1,
    int limit = 10,
    AbsenceType? typeFilter,
    DateTime? startDateFilter,
    DateTime? endDateFilter,
  });

  Future<Either<Failure, int>> getTotalAbsencesCount({
    AbsenceType? typeFilter,
    DateTime? startDateFilter,
    DateTime? endDateFilter,
  });
}

