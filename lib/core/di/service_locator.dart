import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import '../../features/contact/data/datasources/contact_remote_datasource.dart';
import '../../features/contact/data/repositories/contact_repository_impl.dart';
import '../../features/contact/domain/repositories/contact_repository.dart';
import '../../features/contact/domain/usecases/submit_contact_inquiry_usecase.dart';
import '../../features/contact/presentation/cubit/contact_cubit.dart';
import '../../features/projects/data/datasources/project_local_datasource.dart';
import '../../features/projects/data/repositories/project_repository_impl.dart';
import '../../features/projects/domain/repositories/project_repository.dart';
import '../../features/projects/domain/usecases/get_projects_usecase.dart';
import '../../features/projects/presentation/cubit/projects_cubit.dart';
import '../../features/skills/presentation/cubit/skills_cubit.dart';
import '../services/email_relay_service.dart';
import '../services/firebase_service.dart';
import '../services/url_launcher_service.dart';

final GetIt sl = GetIt.instance;

/// Registers all services, repositories, use cases, and Cubits via [GetIt].
Future<void> setupServiceLocator({
  FirebaseService? firebaseService,
  http.Client? httpClient,
}) async {
  await sl.reset();

  final client = httpClient ?? http.Client();
  final resolvedFirebase = firebaseService ?? FirebaseService(httpClient: client);

  // Core Services
  sl.registerSingleton<http.Client>(client);
  sl.registerSingleton<FirebaseService>(resolvedFirebase);
  sl.registerLazySingleton<EmailRelayService>(
    () => EmailRelayService(httpClient: sl<http.Client>()),
  );
  sl.registerLazySingleton<UrlLauncherService>(() => UrlLauncherService());

  // Projects Feature (Clean Architecture)
  sl.registerLazySingleton<ProjectLocalDataSource>(
    () => const ProjectLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<ProjectRepository>(
    () => ProjectRepositoryImpl(sl<ProjectLocalDataSource>()),
  );
  sl.registerLazySingleton<GetProjectsUseCase>(
    () => GetProjectsUseCase(sl<ProjectRepository>()),
  );

  // Contact Feature (Clean Architecture)
  sl.registerLazySingleton<ContactRemoteDataSource>(
    () => ContactRemoteDataSourceImpl(
      sl<FirebaseService>(),
      sl<EmailRelayService>(),
    ),
  );
  sl.registerLazySingleton<ContactRepository>(
    () => ContactRepositoryImpl(sl<ContactRemoteDataSource>()),
  );
  sl.registerLazySingleton<SubmitContactInquiryUseCase>(
    () => SubmitContactInquiryUseCase(sl<ContactRepository>()),
  );

  // Presentation Cubits
  sl.registerFactory<SkillsCubit>(() => SkillsCubit());
  sl.registerFactory<ProjectsCubit>(
    () => ProjectsCubit(getProjectsUseCase: sl<GetProjectsUseCase>())
      ..loadProjects(),
  );
  sl.registerFactory<ContactCubit>(
    () => ContactCubit(
      submitInquiryUseCase: sl<SubmitContactInquiryUseCase>(),
    ),
  );
}
