import 'package:equatable/equatable.dart';
import '../../domain/entities/absence_with_member.dart';

abstract class AbsenceState extends Equatable {
  const AbsenceState();

  @override
  List<Object?> get props => [];
}

class AbsenceInitial extends AbsenceState {
  const AbsenceInitial();
}

class AbsenceLoading extends AbsenceState {
  const AbsenceLoading();
}

class AbsenceLoaded extends AbsenceState {
  final List<AbsenceWithMember> absences;
  final int totalCount;
  final int currentPage;
  final bool hasMore;
  final bool isLoadingMore;

  const AbsenceLoaded({
    required this.absences,
    required this.totalCount,
    required this.currentPage,
    required this.hasMore,
    this.isLoadingMore = false,
  });

  @override
  List<Object?> get props => [
        absences,
        totalCount,
        currentPage,
        hasMore,
        isLoadingMore,
      ];

  AbsenceLoaded copyWith({
    List<AbsenceWithMember>? absences,
    int? totalCount,
    int? currentPage,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return AbsenceLoaded(
      absences: absences ?? this.absences,
      totalCount: totalCount ?? this.totalCount,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class AbsenceError extends AbsenceState {
  final String message;

  const AbsenceError(this.message);

  @override
  List<Object?> get props => [message];
}

class AbsenceEmpty extends AbsenceState {
  const AbsenceEmpty();
}

