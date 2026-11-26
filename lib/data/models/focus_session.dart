/// Timestamps (not UI ticks) define a session so it can be recovered after
/// an app or device restart. The timer engine itself arrives in Milestone 3.
class FocusSession {
  const FocusSession({
    required this.id,
    this.subjectId,
    required this.mode,
    required this.timerType,
    required this.plannedSeconds,
    required this.startedAt,
    this.endedAt,
    this.focusedSeconds = 0,
    this.completed = false,
  });

  final String id;
  final String? subjectId;
  final String mode;
  final String timerType; // stopwatch | countdown | pomodoro
  final int plannedSeconds;
  final DateTime startedAt;
  final DateTime? endedAt;
  final int focusedSeconds;
  final bool completed;

  Map<String, Object?> toMap() => {
        'id': id,
        'subject_id': subjectId,
        'mode': mode,
        'timer_type': timerType,
        'planned_seconds': plannedSeconds,
        'started_at': startedAt.millisecondsSinceEpoch,
        'ended_at': endedAt?.millisecondsSinceEpoch,
        'focused_seconds': focusedSeconds,
        'completed': completed ? 1 : 0,
      };

  factory FocusSession.fromMap(Map<String, Object?> m) => FocusSession(
        id: m['id']! as String,
        subjectId: m['subject_id'] as String?,
        mode: m['mode']! as String,
        timerType: m['timer_type']! as String,
        plannedSeconds: m['planned_seconds']! as int,
        startedAt:
            DateTime.fromMillisecondsSinceEpoch(m['started_at']! as int),
        endedAt: m['ended_at'] == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(m['ended_at']! as int),
        focusedSeconds: m['focused_seconds']! as int,
        completed: (m['completed']! as int) == 1,
      );
}
