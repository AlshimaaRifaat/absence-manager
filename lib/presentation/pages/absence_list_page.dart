import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/absence_bloc.dart';
import '../bloc/absence_event.dart';
import '../bloc/absence_state.dart';
import '../widgets/absence_list_item.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart' as error_widget;
import '../widgets/empty_widget.dart';
import '../widgets/filter_bar.dart';
import '../widgets/export_ical_button.dart';

class AbsenceListPage extends StatelessWidget {
  const AbsenceListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Absence Manager'),
        centerTitle: true,
        actions: const [
          ExportICalButton(),
        ],
      ),
      body: Column(
        children: [
          const FilterBar(),
          Expanded(
            child: BlocBuilder<AbsenceBloc, AbsenceState>(
              builder: (context, state) {
                if (state is AbsenceLoading) {
                  return const LoadingWidget();
                } else if (state is AbsenceError) {
                  return error_widget.AbsenceErrorWidget(
                    message: state.message,
                  );
                } else if (state is AbsenceEmpty) {
                  return const EmptyWidget();
                } else if (state is AbsenceLoaded) {
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          'Total Absences: ${state.totalCount}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      Expanded(
                        child: ListView.builder(
                          itemCount: state.absences.length +
                              (state.hasMore ? 1 : 0) +
                              (state.isLoadingMore ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index == state.absences.length) {
                              if (state.isLoadingMore) {
                                return const Padding(
                                  padding: EdgeInsets.all(16.0),
                                  child: Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );
                              } else if (state.hasMore) {
                                return Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: ElevatedButton(
                                    onPressed: () {
                                      context.read<AbsenceBloc>().add(
                                            const LoadMoreAbsences(),
                                          );
                                    },
                                    child: const Text('Load More'),
                                  ),
                                );
                              }
                            }
                            return AbsenceListItem(
                              absenceWithMember: state.absences[index],
                            );
                          },
                        ),
                      ),
                    ],
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}

