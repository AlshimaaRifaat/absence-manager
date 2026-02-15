import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/utils/constants.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/absence.dart';
import '../../domain/usecases/get_absences.dart';
import '../../domain/usecases/get_total_absences_count.dart';
import 'absence_event.dart';
import 'absence_state.dart';

class AbsenceBloc extends Bloc<AbsenceEvent, AbsenceState> {
  final GetAbsences getAbsences;
  final GetTotalAbsencesCount getTotalAbsencesCount;

  AbsenceType? currentTypeFilter;
  DateTime? currentStartDateFilter;
  DateTime? currentEndDateFilter;

  AbsenceBloc({
    required this.getAbsences,
    required this.getTotalAbsencesCount,
  }) : super(const AbsenceInitial()) {
    on<LoadAbsences>(_onLoadAbsences);
    on<LoadMoreAbsences>(_onLoadMoreAbsences);
    on<FilterByType>(_onFilterByType);
    on<FilterByDate>(_onFilterByDate);
    on<ClearFilters>(_onClearFilters);
  }

  Future<void> _onLoadAbsences(
    LoadAbsences event,
    Emitter<AbsenceState> emit,
  ) async {
    emit(const AbsenceLoading());

    currentTypeFilter = event.typeFilter;
    currentStartDateFilter = event.startDateFilter;
    currentEndDateFilter = event.endDateFilter;

    final absencesResult = await getAbsences(
      page: event.page,
      limit: AppConstants.itemsPerPage,
      typeFilter: currentTypeFilter,
      startDateFilter: currentStartDateFilter,
      endDateFilter: currentEndDateFilter,
    );

    final totalCountResult = await getTotalAbsencesCount(
      typeFilter: currentTypeFilter,
      startDateFilter: currentStartDateFilter,
      endDateFilter: currentEndDateFilter,
    );

    absencesResult.fold(
      (failure) => emit(AbsenceError(_getFailureMessage(failure))),
      (absences) {
        totalCountResult.fold(
          (failure) => emit(AbsenceError(_getFailureMessage(failure))),
          (totalCount) {
            if (absences.isEmpty) {
              emit(const AbsenceEmpty());
            } else {
              final hasMore = absences.length < totalCount;
              emit(AbsenceLoaded(
                absences: absences,
                totalCount: totalCount,
                currentPage: event.page,
                hasMore: hasMore,
              ),);
            }
          },
        );
      },
    );
  }

  Future<void> _onLoadMoreAbsences(
    LoadMoreAbsences event,
    Emitter<AbsenceState> emit,
  ) async {
    if (state is AbsenceLoaded) {
      final currentState = state as AbsenceLoaded;
      if (!currentState.hasMore || currentState.isLoadingMore) {
        return;
      }

      emit(currentState.copyWith(isLoadingMore: true));

      final nextPage = currentState.currentPage + 1;
      final absencesResult = await getAbsences(
        page: nextPage,
        limit: AppConstants.itemsPerPage,
        typeFilter: currentTypeFilter,
        startDateFilter: currentStartDateFilter,
        endDateFilter: currentEndDateFilter,
      );

      absencesResult.fold(
        (failure) => emit(AbsenceError(_getFailureMessage(failure))),
        (newAbsences) {
          final updatedAbsences = [...currentState.absences, ...newAbsences];
          final hasMore = updatedAbsences.length < currentState.totalCount;
          emit(AbsenceLoaded(
            absences: updatedAbsences,
            totalCount: currentState.totalCount,
            currentPage: nextPage,
            hasMore: hasMore,
            isLoadingMore: false,
          ),);
        },
      );
    }
  }

  Future<void> _onFilterByType(
    FilterByType event,
    Emitter<AbsenceState> emit,
  ) async {
    add(LoadAbsences(
      page: 1,
      typeFilter: event.type,
      startDateFilter: currentStartDateFilter,
      endDateFilter: currentEndDateFilter,
    ),);
  }

  Future<void> _onFilterByDate(
    FilterByDate event,
    Emitter<AbsenceState> emit,
  ) async {
    add(LoadAbsences(
      page: 1,
      typeFilter: currentTypeFilter,
      startDateFilter: event.startDate,
      endDateFilter: event.endDate,
    ),);
  }

  Future<void> _onClearFilters(
    ClearFilters event,
    Emitter<AbsenceState> emit,
  ) async {
    currentTypeFilter = null;
    currentStartDateFilter = null;
    currentEndDateFilter = null;
    add(const LoadAbsences(page: 1));
  }

  String _getFailureMessage(Failure failure) {
    if (failure is ServerFailure) {
      return failure.message;
    } else if (failure is NetworkFailure) {
      return failure.message;
    } else if (failure is CacheFailure) {
      return failure.message;
    }
    return 'An unexpected error occurred';
  }
}

