import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/absence.dart';
import '../bloc/absence_bloc.dart';
import '../bloc/absence_event.dart';
import '../bloc/absence_state.dart';

class FilterBar extends StatelessWidget {
  const FilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildTypeFilter(context),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildDateFilter(context),
          ),
          const SizedBox(width: 12),
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              context.read<AbsenceBloc>().add(const ClearFilters());
            },
            tooltip: 'Clear filters',
          ),
        ],
      ),
    );
  }

  Widget _buildTypeFilter(BuildContext context) {
    return BlocBuilder<AbsenceBloc, AbsenceState>(
      builder: (context, state) {
        AbsenceType? selectedType;
        if (state is AbsenceLoaded || state is AbsenceEmpty) {
          selectedType = context.read<AbsenceBloc>().currentTypeFilter;
        }

        return DropdownButtonFormField<AbsenceType?>(
          initialValue: selectedType,
          decoration: const InputDecoration(
            labelText: 'Type',
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            isDense: true,
          ),
          items: const [
            DropdownMenuItem<AbsenceType?>(
              value: null,
              child: Text('All Types'),
            ),
            DropdownMenuItem<AbsenceType>(
              value: AbsenceType.vacation,
              child: Text('Vacation'),
            ),
            DropdownMenuItem<AbsenceType>(
              value: AbsenceType.sickness,
              child: Text('Sickness'),
            ),
          ],
          onChanged: (value) {
            context.read<AbsenceBloc>().add(FilterByType(value));
          },
        );
      },
    );
  }

  Widget _buildDateFilter(BuildContext context) {
    return BlocBuilder<AbsenceBloc, AbsenceState>(
      builder: (context, state) {
        final bloc = context.read<AbsenceBloc>();
        final startDate = bloc.currentStartDateFilter;
        final endDate = bloc.currentEndDateFilter;

        String dateText = 'Date Range';
        if (startDate != null && endDate != null) {
          dateText =
              '${_formatDate(startDate)} - ${_formatDate(endDate)}';
        } else if (startDate != null) {
          dateText = 'From ${_formatDate(startDate)}';
        } else if (endDate != null) {
          dateText = 'Until ${_formatDate(endDate)}';
        }

        return OutlinedButton.icon(
          onPressed: () => _showDateRangePicker(context),
          icon: const Icon(Icons.calendar_today, size: 18),
          label: Text(
            dateText,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12),
          ),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
        );
      },
    );
  }

  Future<void> _showDateRangePicker(BuildContext context) async {
    final bloc = context.read<AbsenceBloc>();
    final initialStartDate = bloc.currentStartDateFilter ?? DateTime.now();
    final initialEndDate = bloc.currentEndDateFilter ?? DateTime.now();

    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      initialDateRange: DateTimeRange(
        start: initialStartDate,
        end: initialEndDate,
      ),
    );

    if (picked != null) {
      bloc.add(FilterByDate(
        startDate: picked.start,
        endDate: picked.end,
      ),);
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

