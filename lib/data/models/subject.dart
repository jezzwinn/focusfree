class Subject {
  const Subject({
    required this.id,
    required this.name,
    required this.colorValue,
    this.dailyGoalMinutes = 60,
    this.weeklyGoalMinutes = 300,
    required this.createdAt,
    this.archived = false,
  });

  final String id;
  final String name;
  final int colorValue;
  final int dailyGoalMinutes;
  final int weeklyGoalMinutes;
  final DateTime createdAt;
  final bool archived;

  Map<String, Object?> toMap() => {
        'id': id,
        'name': name,
        'color': colorValue,
        'daily_goal_minutes': dailyGoalMinutes,
        'weekly_goal_minutes': weeklyGoalMinutes,
        'created_at': createdAt.millisecondsSinceEpoch,
        'archived': archived ? 1 : 0,
      };

  factory Subject.fromMap(Map<String, Object?> m) => Subject(
        id: m['id']! as String,
        name: m['name']! as String,
        colorValue: m['color']! as int,
        dailyGoalMinutes: m['daily_goal_minutes']! as int,
        weeklyGoalMinutes: m['weekly_goal_minutes']! as int,
        createdAt:
            DateTime.fromMillisecondsSinceEpoch(m['created_at']! as int),
        archived: (m['archived']! as int) == 1,
      );
}
