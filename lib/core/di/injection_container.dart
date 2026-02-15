import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import '../../data/datasources/absence_local_data_source.dart';
import '../../data/repositories/absence_repository_impl.dart';
import '../../domain/repositories/absence_repository.dart';
import '../../domain/usecases/get_absences.dart';
import '../../domain/usecases/get_total_absences_count.dart';

final getIt = GetIt.instance;

Future<void> init() async {
  // External
  getIt.registerLazySingleton(() => http.Client());

  // Data sources
  getIt.registerLazySingleton<AbsenceLocalDataSource>(
    () => AbsenceLocalDataSourceImpl(),
  );

  // Repositories
  getIt.registerLazySingleton<AbsenceRepository>(
    () => AbsenceRepositoryImpl(getIt<AbsenceLocalDataSource>()),
  );

  // Use cases
  getIt.registerLazySingleton(() => GetAbsences(getIt<AbsenceRepository>()));
  getIt.registerLazySingleton(
    () => GetTotalAbsencesCount(getIt<AbsenceRepository>()),
  );
}

