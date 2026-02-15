import 'package:dartz/dartz.dart';
import '../../domain/entities/absence.dart';
import '../../domain/entities/absence_with_member.dart';
import '../../domain/repositories/absence_repository.dart';
import '../../core/error/failures.dart';
import '../datasources/absence_local_data_source.dart';
import '../models/absence_model.dart';

class AbsenceRepositoryImpl implements AbsenceRepository {
  final AbsenceLocalDataSource localDataSource;

  AbsenceRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, List<AbsenceWithMember>>> getAbsences({
    int page = 1,
    int limit = 10,
    AbsenceType? typeFilter,
    DateTime? startDateFilter,
    DateTime? endDateFilter,
  }) async {
    try {
      final absences = await localDataSource.getAbsences();
      final members = await localDataSource.getMembers();

      // Create a map of userId to Member for quick lookup
      final memberMap = {
        for (var member in members) member.userId: member,
      };

      // Filter absences
      var filteredAbsences = absences.where((absence) {
        // Type filter
        if (typeFilter != null && absence.type != typeFilter) {
          return false;
        }

        // Date filter
        if (startDateFilter != null || endDateFilter != null) {
          final absenceStart = absence.startDate;
          final absenceEnd = absence.endDate;

          if (startDateFilter != null && absenceEnd.isBefore(startDateFilter)) {
            return false;
          }
          if (endDateFilter != null && absenceStart.isAfter(endDateFilter)) {
            return false;
          }
        }

        return true;
      }).toList();

      // Sort by start date descending (most recent first)
      filteredAbsences.sort((a, b) => b.startDate.compareTo(a.startDate));

      // Paginate
      final startIndex = (page - 1) * limit;
      final endIndex = startIndex + limit;
      final paginatedAbsences = filteredAbsences.length > startIndex
          ? filteredAbsences.sublist(
              startIndex,
              endIndex > filteredAbsences.length
                  ? filteredAbsences.length
                  : endIndex,
            )
          : <AbsenceModel>[];

      // Combine with members
      final result = paginatedAbsences
          .map((absence) {
            final member = memberMap[absence.userId];
            if (member == null) {
              return null;
            }
            return AbsenceWithMember(
              absence: absence,
              member: member,
            );
          })
          .whereType<AbsenceWithMember>()
          .toList();

      return Right(result);
    } on CacheFailure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(CacheFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, int>> getTotalAbsencesCount({
    AbsenceType? typeFilter,
    DateTime? startDateFilter,
    DateTime? endDateFilter,
  }) async {
    try {
      final absences = await localDataSource.getAbsences();
      final members = await localDataSource.getMembers();

      // Create a map of userId to Member for quick lookup
      final memberMap = {
        for (var member in members) member.userId: member,
      };

      // Filter absences
      final filteredAbsences = absences.where((absence) {
        // Check if member exists
        if (!memberMap.containsKey(absence.userId)) {
          return false;
        }

        // Type filter
        if (typeFilter != null && absence.type != typeFilter) {
          return false;
        }

        // Date filter
        if (startDateFilter != null || endDateFilter != null) {
          final absenceStart = absence.startDate;
          final absenceEnd = absence.endDate;

          if (startDateFilter != null && absenceEnd.isBefore(startDateFilter)) {
            return false;
          }
          if (endDateFilter != null && absenceStart.isAfter(endDateFilter)) {
            return false;
          }
        }

        return true;
      }).toList();

      return Right(filteredAbsences.length);
    } on CacheFailure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(CacheFailure('Unexpected error: ${e.toString()}'));
    }
  }
}

