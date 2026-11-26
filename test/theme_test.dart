import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:focusfree/core/theme/app_theme.dart';
import 'package:focusfree/core/theme/design_tokens.dart';

void main() {
  test('every theme builds; AMOLED background is pure black', () {
    for (final k in FfThemeKind.values) {
      expect(AppTheme.build(k).useMaterial3, isTrue);
    }
    expect(AppTheme.build(FfThemeKind.amoledBlack).scaffoldBackgroundColor,
        FfColors.black);
  });

  test('custom accent becomes primary colour', () {
    const c = Color(0xFFFBBF24);
    expect(AppTheme.build(FfThemeKind.darkForest, accent: c).colorScheme.primary, c);
  });
}
