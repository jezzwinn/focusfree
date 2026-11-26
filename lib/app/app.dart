import 'package:flutter/material.dart';

import '../core/routing/app_shell.dart';
import '../core/services/platform/app_blocking_service.dart';
import '../core/theme/app_theme.dart';

class FocusFreeApp extends StatefulWidget {
  const FocusFreeApp({super.key});

  @override
  State<FocusFreeApp> createState() => _FocusFreeAppState();
}

class _FocusFreeAppState extends State<FocusFreeApp> {
  final ThemeController _theme = ThemeController();
  final AppBlockingService _blocking = createAppBlockingService();

  @override
  void dispose() {
    _theme.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _theme,
      builder: (context, _) => MaterialApp(
        title: 'FOCUSFREE',
        debugShowCheckedModeBanner: false,
        theme: _theme.theme,
        home: AppShell(themeController: _theme, blockingService: _blocking),
      ),
    );
  }
}
