import 'package:flutter_test/flutter_test.dart';

import 'package:fittrack/features/calendar/domain/entities/scheduled_workout_entity.dart';
import 'package:fittrack/features/calendar/data/repositories/mock_calendar_repository.dart';
import 'package:fittrack/features/calendar/domain/training_streak.dart';
import 'package:fittrack/features/calendar/presentation/cubit/calendar_cubit.dart';

void main() {
  final now = DateTime(2026, 3, 2, 18);

  ScheduledWorkoutEntity seance(DateTime date, {bool terminee = true}) =>
      ScheduledWorkoutEntity(
        id: '$date',
        workoutId: '1',
        workoutName: 'Essai',
        scheduledDate: date,
        type: WorkoutType.strength,
        isCompleted: terminee,
      );

  test('Sans séance terminée, la série est nulle', () {
    expect(trainingStreak([], now), 0);
    expect(trainingStreak([seance(now, terminee: false)], now), 0);
  });

  test('Compte les jours d\'affilée, même entre deux mois', () {
    final jours = [now, DateTime(2026, 3, 1), DateTime(2026, 2, 28)];
    expect(trainingStreak(jours.map(seance).toList(), now), 3);
  });

  test('Deux séances le même jour comptent pour un seul jour', () {
    expect(trainingStreak([seance(now), seance(DateTime(2026, 3, 2, 8))], now), 1);
  });

  test('La série tient tant que la séance du jour reste à faire', () {
    final seances = [
      seance(now, terminee: false),
      seance(DateTime(2026, 3, 1)),
      seance(DateTime(2026, 2, 28)),
    ];
    expect(trainingStreak(seances, now), 2);
  });

  test('Un jour manqué arrête la série', () {
    expect(trainingStreak([seance(now), seance(DateTime(2026, 2, 27))], now), 1);
    expect(trainingStreak([seance(DateTime(2026, 2, 27))], now), 0);
  });

  test('La série ne dépend pas du mois affiché', () async {
    // Les données de démonstration ont une séance terminée hier et avant-hier
    final cubit = CalendarCubit(repository: MockCalendarRepository());
    await cubit.loadMonth(DateTime(2020, 1));
    expect(cubit.state.scheduledWorkouts, isEmpty);
    expect(cubit.state.streak, 2);
  });
}
