import 'package:dartz/dartz.dart';
import '../entities/absence.dart';
import '../entities/absence_with_member.dart';
import '../repositories/absence_repository.dart';
import '../../core/error/failures.dart';

class GetAbsences {
  final AbsenceRepository repository;

  GetAbsences(this.repository);

  Future<Either<Failure, List<AbsenceWithMember>>> call({
    int page = 1,
    int limit = 10,
    AbsenceType? typeFilter,
    DateTime? startDateFilter,
    DateTime? endDateFilter,
  }) async {
    return await repository.getAbsences(
      page: page,
      limit: limit,
      typeFilter: typeFilter,
      startDateFilter: startDateFilter,
      endDateFilter: endDateFilter,
    );
  }
}

