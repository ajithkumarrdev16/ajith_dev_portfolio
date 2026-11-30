import 'package:ajith_dev_portfolio/features/skills/presentation/cubit/skills_cubit.dart';
import 'package:ajith_dev_portfolio/features/skills/presentation/cubit/skills_state.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SkillsCubit', () {
    test('exposes all 9 skill categories by default', () {
      final cubit = SkillsCubit();
      expect(cubit.state.categories.length, 9);
      expect(cubit.state.visibleCategories.length, 9);
      cubit.close();
    });

    blocTest<SkillsCubit, SkillsState>(
      'filters by category and search query accurately',
      build: () => SkillsCubit(),
      act: (cubit) {
        cubit.selectCategory('payments_maps');
        cubit.updateQuery('TWINT');
      },
      verify: (cubit) {
        expect(cubit.state.visibleCategories.length, 1);
        expect(
          cubit.state.visibleCategories.first.skills,
          ['TWINT'],
        );
      },
    );
  });
}
