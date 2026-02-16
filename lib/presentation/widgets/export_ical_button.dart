import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import '../../core/utils/ical_generator.dart';
import '../../domain/entities/absence_with_member.dart';
import '../bloc/absence_bloc.dart';
import '../bloc/absence_state.dart';

class ExportICalButton extends StatelessWidget {
  const ExportICalButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AbsenceBloc, AbsenceState>(
      builder: (context, state) {
        if (state is! AbsenceLoaded || state.absences.isEmpty) {
          return const SizedBox.shrink();
        }

        return IconButton(
          icon: const Icon(Icons.calendar_today),
          onPressed: () => _exportICal(context, state.absences),
          tooltip: 'Export to iCal',
        );
      },
    );
  }

  Future<void> _exportICal(
    BuildContext context,
    List<AbsenceWithMember> absences,
  ) async {
    try {
      final icalContent = ICalGenerator.generateICalContent(absences);
      
      // For mobile, we'll save to a temporary file and share it
      // For web, we'll trigger a download
      final fileName = 'absences_${DateTime.now().millisecondsSinceEpoch}.ics';
      
      if (Platform.isAndroid || Platform.isIOS) {
        // On mobile, save to app's cache directory (accessible for sharing)
        final directory = await getTemporaryDirectory();
        final file = await ICalGenerator.saveICalFile(
          icalContent,
          '${directory.path}/$fileName',
        );
        
        // Share the file directly
        if (context.mounted) {
          await _shareICalFile(context, file);
        }
      } else {
        // For web/desktop, create a download link
        final uri = Uri.dataFromString(
          icalContent,
          mimeType: 'text/calendar',
        );
        
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri);
        } else {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Could not open calendar file'),
              ),
            );
          }
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error exporting calendar: $e'),
          ),
        );
      }
    }
  }

  Future<void> _shareICalFile(BuildContext context, File file) async {
    try {
      final xFile = XFile(file.path, mimeType: 'text/calendar');
      await Share.shareXFiles(
        [xFile],
        subject: 'Absence Calendar Export',
        text: 'Export of absences in iCal format. You can import this file into Outlook, Google Calendar, or any calendar app that supports iCal format.',
      );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error sharing calendar file: $e'),
          ),
        );
      }
    }
  }
}

