import 'dart:io';
import '../../domain/entities/absence_with_member.dart';
import '../../domain/entities/absence.dart';

class ICalGenerator {
  static String generateICalContent(List<AbsenceWithMember> absences) {
    final buffer = StringBuffer();
    
    // iCal header
    buffer.writeln('BEGIN:VCALENDAR');
    buffer.writeln('VERSION:2.0');
    buffer.writeln('PRODID:-//Absence Manager//EN');
    buffer.writeln('CALSCALE:GREGORIAN');
    buffer.writeln('METHOD:PUBLISH');

    // Add each absence as a VEVENT
    for (final absenceWithMember in absences) {
      final absence = absenceWithMember.absence;
      final member = absenceWithMember.member;
      
      buffer.writeln('BEGIN:VEVENT');
      buffer.writeln('UID:absence-${absence.id}@absence-manager');
      buffer.writeln('DTSTART:${_formatDateForICal(absence.startDate)}');
      buffer.writeln('DTEND:${_formatDateForICal(absence.endDate.add(const Duration(days: 1)))}');
      buffer.writeln('SUMMARY:${_getAbsenceTypeText(absence.type)} - ${member.name}');
      
      final description = StringBuffer();
      description.writeln('Status: ${_getStatusText(absence.status)}');
      if (absence.memberNote.isNotEmpty) {
        description.writeln('Member Note: ${absence.memberNote}');
      }
      if (absence.admitterNote.isNotEmpty) {
        description.writeln('Admitter Note: ${absence.admitterNote}');
      }
      
      buffer.writeln('DESCRIPTION:${_escapeText(description.toString())}');
      buffer.writeln('STATUS:${_getICalStatus(absence.status)}');
      buffer.writeln('END:VEVENT');
    }

    // iCal footer
    buffer.writeln('END:VCALENDAR');
    
    return buffer.toString();
  }

  static String _formatDateForICal(DateTime date) {
    // iCal format: YYYYMMDDTHHMMSSZ
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${year}${month}${day}T000000Z';
  }

  static String _getAbsenceTypeText(dynamic absenceType) {
    if (absenceType == AbsenceType.sickness) {
      return 'Sickness';
    } else if (absenceType == AbsenceType.vacation) {
      return 'Vacation';
    }
    return 'Absence';
  }

  static String _getStatusText(dynamic status) {
    if (status == AbsenceStatus.confirmed) {
      return 'Confirmed';
    } else if (status == AbsenceStatus.rejected) {
      return 'Rejected';
    } else if (status == AbsenceStatus.requested) {
      return 'Requested';
    }
    return 'Unknown';
  }

  static String _getICalStatus(dynamic status) {
    if (status == AbsenceStatus.confirmed) {
      return 'CONFIRMED';
    } else if (status == AbsenceStatus.rejected) {
      return 'CANCELLED';
    } else if (status == AbsenceStatus.requested) {
      return 'TENTATIVE';
    }
    return 'TENTATIVE';
  }

  static String _escapeText(String text) {
    return text
        .replaceAll('\\', '\\\\')
        .replaceAll(',', '\\,')
        .replaceAll(';', '\\;')
        .replaceAll('\n', '\\n')
        .replaceAll('\r', '');
  }

  static Future<File> saveICalFile(String content, String fileName) async {
    final file = File(fileName);
    await file.writeAsString(content);
    return file;
  }
}

