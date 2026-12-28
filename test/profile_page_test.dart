import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:fittrack/features/auth/data/repositories/mock_auth_repository.dart';
import 'package:fittrack/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:fittrack/features/gamification/presentation/bloc/gamification_cubit.dart';
import 'package:fittrack/features/home/presentation/pages/profile_page.dart';
import 'package:fittrack/features/workouts/domain/entities/workout_entity.dart';
import 'package:fittrack/features/workouts/domain/repositories/workout_repository.dart';
import 'package:mocktail/mocktail.dart';

class _Seances extends Mock implements WorkoutRepository {}

void main() {
  Future<void> ouvrir(WidgetTester tester, List<WorkoutEntity> seances, int xp) async {
    final repository = _Seances();
    when(() => repository.getWorkouts(templatesOnly: false))
        .thenAnswer((_) async => seances);
    await tester.pumpWidget(
      RepositoryProvider<WorkoutRepository>.value(
        value: repository,
        child: MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => AuthBloc(authRepository: MockAuthRepository())),
            BlocProvider(create: (_) => GamificationCubit()..addXP(xp)),
          ],
          child: const MaterialApp(home: ProfilePage()),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
  }

  WorkoutEntity seance(String id, int secondes) => WorkoutEntity(
      id: id, name: id, date: DateTime(2026, 3, 1), duration: secondes, exercises: const []);

  testWidgets('Le profil affiche les vraies séances et le vrai niveau', (tester) async {
    await ouvrir(tester, [
      seance('a', 3600),
      seance('b', 1500),
      const WorkoutEntity(id: 'modele', name: 'modele', exercises: [], isTemplate: true),
    ], 110);

    expect(find.text('2'), findsOneWidget);
    expect(find.text('1h25'), findsOneWidget);
    expect(find.text('10'), findsOneWidget);
    expect(find.textContaining('Niveau 2'), findsOneWidget);
  });

  testWidgets('Un nouveau compte part de zéro', (tester) async {
    await ouvrir(tester, [], 0);

    expect(find.text('0'), findsNWidgets(2)); // séances et XP
    expect(find.text('0h00'), findsOneWidget);
    expect(find.textContaining('Niveau 1'), findsOneWidget);
  });
}
