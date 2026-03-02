import 'package:dartz/dartz.dart';
import '../entities/absence.dart';
import '../repositories/absence_repository.dart';
import '../../core/error/failures.dart';

class GetTotalAbsencesCount {
  final AbsenceRepository repository;

  GetTotalAbsencesCount(this.repository);

  Future<Either<Failure, int>> call({
    AbsenceType? typeFilter,
    DateTime? startDateFilter,
    DateTime? endDateFilter,
  }) async {
    return await repository.getTotalAbsencesCount(
      typeFilter: typeFilter,
      startDateFilter: startDateFilter,
      endDateFilter: endDateFilter,
    );
  }
}

