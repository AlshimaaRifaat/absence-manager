import 'package:equatable/equatable.dart';
import '../../domain/entities/absence.dart';

abstract class AbsenceEvent extends Equatable {
  const AbsenceEvent();

  @override
  List<Object?> get props => [];
}

class LoadAbsences extends AbsenceEvent {
  final int page;
  final AbsenceType? typeFilter;
  final DateTime? startDateFilter;
  final DateTime? endDateFilter;

  const LoadAbsences({
    this.page = 1,
    this.typeFilter,
    this.startDateFilter,
    this.endDateFilter,
  });

  @override
  List<Object?> get props => [page, typeFilter, startDateFilter, endDateFilter];
}

class LoadMoreAbsences extends AbsenceEvent {
  const LoadMoreAbsences();
}

class FilterByType extends AbsenceEvent {
  final AbsenceType? type;

  const FilterByType(this.type);

  @override
  List<Object?> get props => [type];
}

class FilterByDate extends AbsenceEvent {
  final DateTime? startDate;
  final DateTime? endDate;

  const FilterByDate({
    this.startDate,
    this.endDate,
  });

  @override
  List<Object?> get props => [startDate, endDate];
}

class ClearFilters extends AbsenceEvent {
  const ClearFilters();
}

