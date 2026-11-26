import 'package:flutter/material.dart';

import '../../core/theme/design_tokens.dart';
import '../../shared/widgets/progress_ring.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _days = [
    'Monday', 'Tuesday', 'Wednesday', 'Thursday',
    'Friday', 'Saturday', 'Sunday'
  ];
  static const _months = [
    'January', 'February', 'March', 'April', 'May', 'June', 'July',
    'August', 'September', 'October', 'November', 'December'
  ];

  static String greeting(int hour) {
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final DateTime now = DateTime.now();
    final ThemeData t = Theme.of(context);
    final String date =
        '${_days[now.weekday - 1]}, ${now.day} ${_months[now.month - 1]}';
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(FfSpacing.lg),
          children: [
            Text(greeting(now.hour), style: t.textTheme.headlineMedium),
            Text(date, style: t.textTheme.bodyMedium),
            const SizedBox(height: FfSpacing.xs),
            Text('Focus better. Study freely.',
                style: t.textTheme.bodySmall
                    ?.copyWith(color: t.colorScheme.primary)),
            const SizedBox(height: FfSpacing.xl),
            Center(
              child: ProgressRing(
                progress: 0,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('00:00', style: t.textTheme.displayMedium),
                    Text('Timer: Milestone 3', style: t.textTheme.bodySmall),
                  ],
                ),
              ),
            ),
            const SizedBox(height: FfSpacing.xl),
            const FilledButton(
              onPressed: null,
              child: Text('Start focus (not available yet)'),
            ),
            const SizedBox(height: FfSpacing.lg),
            const Card(
              child: ListTile(
                title: Text('Today'),
                subtitle: Text('0 min studied. Statistics arrive in Milestone 6.'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
