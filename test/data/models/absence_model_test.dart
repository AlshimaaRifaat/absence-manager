import 'package:flutter_test/flutter_test.dart';
import 'package:absence_manager/data/models/absence_model.dart';
import 'package:absence_manager/domain/entities/absence.dart';

void main() {
  group('AbsenceModel', () {
    test('should be a subclass of Absence entity', () {
      // arrange
      final json = {
        'id': 1,
        'userId': 1,
        'crewId': 1,
        'type': 'vacation',
        'startDate': '2021-01-01',
        'endDate': '2021-01-05',
        'memberNote': 'Test note',
        'admitterNote': '',
        'admitterId': null,
        'createdAt': '2021-01-01T10:00:00.000+01:00',
        'confirmedAt': '2021-01-01T11:00:00.000+01:00',
        'rejectedAt': null,
      };

      // act
      final result = AbsenceModel.fromJson(json);

      // assert
      expect(result, isA<Absence>());
      expect(result.id, 1);
      expect(result.type, AbsenceType.vacation);
      expect(result.status, AbsenceStatus.confirmed);
    });

    test('should parse sickness type correctly', () {
      // arrange
      final json = {
        'id': 1,
        'userId': 1,
        'crewId': 1,
        'type': 'sickness',
        'startDate': '2021-01-01',
        'endDate': '2021-01-05',
        'memberNote': '',
        'admitterNote': '',
        'admitterId': null,
        'createdAt': '2021-01-01T10:00:00.000+01:00',
        'confirmedAt': null,
        'rejectedAt': null,
      };

      // act
      final result = AbsenceModel.fromJson(json);

      // assert
      expect(result.type, AbsenceType.sickness);
      expect(result.status, AbsenceStatus.requested);
    });

    test('should parse rejected status correctly', () {
      // arrange
      final json = {
        'id': 1,
        'userId': 1,
        'crewId': 1,
        'type': 'vacation',
        'startDate': '2021-01-01',
        'endDate': '2021-01-05',
        'memberNote': '',
        'admitterNote': '',
        'admitterId': null,
        'createdAt': '2021-01-01T10:00:00.000+01:00',
        'confirmedAt': null,
        'rejectedAt': '2021-01-01T11:00:00.000+01:00',
      };

      // act
      final result = AbsenceModel.fromJson(json);

      // assert
      expect(result.status, AbsenceStatus.rejected);
    });
  });
}

