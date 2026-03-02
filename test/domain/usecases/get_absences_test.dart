import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart' as mocktail;
import 'package:absence_manager/domain/entities/absence.dart';
import 'package:absence_manager/domain/entities/absence_with_member.dart';
import 'package:absence_manager/domain/entities/member.dart';
import 'package:absence_manager/domain/repositories/absence_repository.dart';
import 'package:absence_manager/domain/usecases/get_absences.dart';
import 'package:absence_manager/core/error/failures.dart';

class MockAbsenceRepository extends mocktail.Mock implements AbsenceRepository {}

void main() {
  late GetAbsences useCase;
  late MockAbsenceRepository mockRepository;

  setUp(() {
    mockRepository = MockAbsenceRepository();
    useCase = GetAbsences(mockRepository);
  });

  final tAbsence = Absence(
    id: 1,
    userId: 1,
    crewId: 1,
    type: AbsenceType.vacation,
    startDate: DateTime(2021, 1, 1),
    endDate: DateTime(2021, 1, 5),
    memberNote: 'Test note',
    admitterNote: '',
    admitterId: null,
    createdAt: DateTime(2021, 1, 1),
    status: AbsenceStatus.confirmed,
  );

  final tMember = Member(
    id: 1,
    userId: 1,
    crewId: 1,
    name: 'Test User',
    image: 'https://example.com/image.jpg',
  );

  final tAbsenceWithMember = AbsenceWithMember(
    absence: tAbsence,
    member: tMember,
  );

  test('should get absences from the repository', () async {
    // arrange
    mocktail.when(() => mockRepository.getAbsences(
          page: mocktail.any(named: 'page'),
          limit: mocktail.any(named: 'limit'),
          typeFilter: mocktail.any(named: 'typeFilter'),
          startDateFilter: mocktail.any(named: 'startDateFilter'),
          endDateFilter: mocktail.any(named: 'endDateFilter'),
        )).thenAnswer((_) async => Right([tAbsenceWithMember]));

    // act - call with explicit default parameters
    final result = await useCase(
      page: 1,
      limit: 10,
      typeFilter: null,
      startDateFilter: null,
      endDateFilter: null,
    );

    // assert
    expect(result.isRight(), true);
    result.fold(
      (failure) => fail('Expected Right but got Left: $failure'),
      (absences) {
        expect(absences, [tAbsenceWithMember]);
        expect(absences.length, 1);
      },
    );
    mocktail.verify(() => mockRepository.getAbsences(
          page: 1,
          limit: 10,
          typeFilter: null,
          startDateFilter: null,
          endDateFilter: null,
        ));
  });

  test('should return failure when repository fails', () async {
    // arrange
    mocktail.when(() => mockRepository.getAbsences(
          page: mocktail.any(named: 'page'),
          limit: mocktail.any(named: 'limit'),
          typeFilter: mocktail.any(named: 'typeFilter'),
          startDateFilter: mocktail.any(named: 'startDateFilter'),
          endDateFilter: mocktail.any(named: 'endDateFilter'),
        )).thenAnswer((_) async => const Left(CacheFailure('Cache error')));

    // act - call with explicit default parameters
    final result = await useCase(
      page: 1,
      limit: 10,
      typeFilter: null,
      startDateFilter: null,
      endDateFilter: null,
    );

    // assert
    expect(result.isLeft(), true);
    result.fold(
      (failure) {
        expect(failure, const CacheFailure('Cache error'));
      },
      (absences) => fail('Expected Left but got Right: $absences'),
    );
  });
}

