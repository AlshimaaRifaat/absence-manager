import 'dart:convert';
import 'dart:io';
import '../../core/error/failures.dart';
import '../../core/utils/constants.dart';
import '../models/absence_model.dart';
import '../models/member_model.dart';

abstract class AbsenceLocalDataSource {
  Future<List<AbsenceModel>> getAbsences();
  Future<List<MemberModel>> getMembers();
}

class AbsenceLocalDataSourceImpl implements AbsenceLocalDataSource {
  @override
  Future<List<AbsenceModel>> getAbsences() async {
    try {
      final file = File(AppConstants.absencesJsonPath);
      if (!await file.exists()) {
        throw const CacheFailure('Absences file not found');
      }
      final content = await file.readAsString();
      final jsonData = jsonDecode(content) as Map<String, dynamic>;
      final payload = jsonData['payload'] as List<dynamic>;
      return payload
          .map((json) => AbsenceModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on CacheFailure {
      rethrow;
    } catch (e) {
      throw CacheFailure('Failed to load absences: ${e.toString()}');
    }
  }

  @override
  Future<List<MemberModel>> getMembers() async {
    try {
      final file = File(AppConstants.membersJsonPath);
      if (!await file.exists()) {
        throw const CacheFailure('Members file not found');
      }
      final content = await file.readAsString();
      final jsonData = jsonDecode(content) as Map<String, dynamic>;
      final payload = jsonData['payload'] as List<dynamic>;
      return payload
          .map((json) => MemberModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on CacheFailure {
      rethrow;
    } catch (e) {
      throw CacheFailure('Failed to load members: ${e.toString()}');
    }
  }
}

