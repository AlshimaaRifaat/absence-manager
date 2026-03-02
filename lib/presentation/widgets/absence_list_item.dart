import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../domain/entities/absence_with_member.dart';
import '../../domain/entities/absence.dart';

class AbsenceListItem extends StatelessWidget {
  final AbsenceWithMember absenceWithMember;

  const AbsenceListItem({
    super.key,
    required this.absenceWithMember,
  });

  @override
  Widget build(BuildContext context) {
    final absence = absenceWithMember.absence;
    final member = absenceWithMember.member;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundImage: CachedNetworkImageProvider(member.image),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        member.name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _getAbsenceTypeText(absence.type),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                _buildStatusChip(context, absence.status),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16),
                const SizedBox(width: 8),
                Text(
                  '${_formatDate(absence.startDate)} - ${_formatDate(absence.endDate)}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
            if (absence.memberNote.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                'Note: ${absence.memberNote}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            if (absence.admitterNote.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                'Admitter Note: ${absence.admitterNote}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontStyle: FontStyle.italic,
                    ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(BuildContext context, AbsenceStatus status) {
    Color color;
    String text;

    switch (status) {
      case AbsenceStatus.confirmed:
        color = Colors.green;
        text = 'Confirmed';
        break;
      case AbsenceStatus.rejected:
        color = Colors.red;
        text = 'Rejected';
        break;
      case AbsenceStatus.requested:
        color = Colors.orange;
        text = 'Requested';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  String _getAbsenceTypeText(AbsenceType type) {
    switch (type) {
      case AbsenceType.sickness:
        return 'Sickness';
      case AbsenceType.vacation:
        return 'Vacation';
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

