import 'package:ajith_dev_portfolio/features/projects/data/datasources/project_local_datasource.dart';
import 'package:ajith_dev_portfolio/features/projects/data/repositories/project_repository_impl.dart';
import 'package:ajith_dev_portfolio/features/projects/domain/usecases/get_projects_usecase.dart';
import 'package:ajith_dev_portfolio/features/projects/presentation/cubit/projects_cubit.dart';
import 'package:ajith_dev_portfolio/features/projects/presentation/cubit/projects_state.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late GetProjectsUseCase getProjectsUseCase;

  setUp(() {
    const dataSource = ProjectLocalDataSourceImpl();
    const repository = ProjectRepositoryImpl(dataSource);
    getProjectsUseCase = const GetProjectsUseCase(repository);
  });

  group('ProjectsCubit', () {
    test('loads all 5 verified portfolio projects', () async {
      final cubit = ProjectsCubit(getProjectsUseCase: getProjectsUseCase);
      await cubit.loadProjects();

      expect(cubit.state.isLoading, isFalse);
      expect(cubit.state.projects.length, 5);
      expect(
        cubit.state.projects.map((p) => p.title),
        containsAll([
          'SEMINGO',
          'UNGARENT',
          'CARE DAILY',
          'MEALHOOD',
          'BRAKE TIME',
        ]),
      );

      final brakeTime =
          cubit.state.projects.firstWhere((p) => p.title == 'BRAKE TIME');
      expect(brakeTime.technologies, ['Flutter', 'Dart']);
      await cubit.close();
    });

    blocTest<ProjectsCubit, ProjectsState>(
      'filters projects by selected industry',
      build: () => ProjectsCubit(getProjectsUseCase: getProjectsUseCase),
      act: (cubit) async {
        await cubit.loadProjects();
        cubit.selectIndustry('Healthcare');
      },
      verify: (cubit) {
        expect(cubit.state.selectedIndustry, 'Healthcare');
        expect(cubit.state.filteredProjects.length, 1);
        expect(cubit.state.filteredProjects.first.title, 'CARE DAILY');
      },
    );
  });
}
