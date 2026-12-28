import 'entities/scheduled_workout_entity.dart';

/// Nombre de jours d'affilée avec au moins une séance terminée.
///
/// La série reste valable tant que la séance du jour n'est pas encore faite :
/// on compte alors à partir d'hier.
int trainingStreak(List<ScheduledWorkoutEntity> workouts, DateTime now) {
  final days = {
    for (final w in workouts)
      if (w.isCompleted) _day(w.completedAt ?? w.scheduledDate),
  };

  var day = _day(now);
  if (!days.contains(day)) day = _previous(day);

  var streak = 0;
  while (days.contains(day)) {
    streak++;
    day = _previous(day);
  }
  return streak;
}

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

DateTime _previous(DateTime d) => DateTime(d.year, d.month, d.day - 1);
