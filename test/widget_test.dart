import 'package:flutter_test/flutter_test.dart';
import 'package:focusfree/app/app.dart';
import 'package:focusfree/features/home/home_screen.dart';

void main() {
  test('greeting by hour', () {
    expect(HomeScreen.greeting(8), 'Good morning');
    expect(HomeScreen.greeting(13), 'Good afternoon');
    expect(HomeScreen.greeting(20), 'Good evening');
  });

  testWidgets('shell shows five tabs and honest blocking status',
      (tester) async {
    await tester.pumpWidget(const FocusFreeApp());
    expect(find.text('Focus better. Study freely.'), findsOneWidget);
    for (final label in ['Home', 'Focus', 'Statistics', 'Friends', 'Settings']) {
      expect(find.text(label), findsWidgets);
    }
    await tester.tap(find.text('Settings').last);
    await tester.pumpAndSettle();
    expect(find.text('notImplemented'), findsOneWidget);
  });
}
