import 'package:flutter/material.dart';

import 'design_tokens.dart';

enum FfThemeKind { emeraldGreen, darkForest, amoledBlack, light }

extension FfThemeKindLabel on FfThemeKind {
  String get label => switch (this) {
        FfThemeKind.emeraldGreen => 'Emerald green',
        FfThemeKind.darkForest => 'Dark forest',
        FfThemeKind.amoledBlack => 'AMOLED black',
        FfThemeKind.light => 'Light',
      };
}

abstract final class AppTheme {
  static ThemeData build(FfThemeKind kind, {Color? accent}) {
    final Brightness brightness =
        kind == FfThemeKind.light ? Brightness.light : Brightness.dark;
    final Color seed = accent ??
        (kind == FfThemeKind.emeraldGreen
            ? FfColors.emerald
            : FfColors.mint);
    final Color background = switch (kind) {
      FfThemeKind.emeraldGreen => FfColors.deepEmerald,
      FfThemeKind.darkForest => FfColors.forest,
      FfThemeKind.amoledBlack => FfColors.black,
      FfThemeKind.light => FfColors.lightBackground,
    };
    final Color surface = switch (kind) {
      FfThemeKind.emeraldGreen => const Color(0xFF0A5C47),
      FfThemeKind.darkForest => FfColors.forestSurface,
      FfThemeKind.amoledBlack => const Color(0xFF0B0B0B),
      FfThemeKind.light => FfColors.lightSurface,
    };

    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: brightness,
    ).copyWith(surface: surface, primary: accent ?? FfColors.mint);

    final ThemeData base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      visualDensity: VisualDensity.adaptivePlatformDensity,
    );

    return base.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: scheme.onSurface,
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FfRadius.md),
          side: BorderSide(color: scheme.onSurface.withValues(alpha: 0.08)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: scheme.primary.withValues(alpha: 0.2),
      ),
    );
  }
}

/// Holds the current theme choice. Persistence is added in Milestone 2.
class ThemeController extends ChangeNotifier {
  FfThemeKind _kind = FfThemeKind.emeraldGreen;
  Color? _accent;

  FfThemeKind get kind => _kind;
  Color? get accent => _accent;
  ThemeData get theme => AppTheme.build(_kind, accent: _accent);

  void setKind(FfThemeKind kind) {
    _kind = kind;
    notifyListeners();
  }

  void setAccent(Color? accent) {
    _accent = accent;
    notifyListeners();
  }
}
