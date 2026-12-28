import 'package:flutter_test/flutter_test.dart';

import 'package:fittrack/features/gamification/presentation/bloc/gamification_cubit.dart';

void main() {
  test('Sous le seuil de 100 XP, le niveau ne change pas', () {
    final cubit = GamificationCubit()..addXP(60);
    expect(cubit.state.stats.level, 1);
    expect(cubit.state.stats.currentXP, 60);
  });

  test('Passer le seuil augmente le niveau et le seuil suivant de 20 %', () {
    final cubit = GamificationCubit()..addXP(110);
    expect(cubit.state.stats.level, 2);
    expect(cubit.state.stats.currentXP, 10);
    expect(cubit.state.stats.maxXP, 120);
  });

  test('Un gros gain peut faire passer plusieurs niveaux', () {
    final cubit = GamificationCubit()..addXP(230); // 100 + 120, puis 10 restants
    expect(cubit.state.stats.level, 3);
    expect(cubit.state.stats.currentXP, 10);
  });
}
