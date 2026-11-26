import 'package:flutter/material.dart';

import '../../core/services/platform/app_blocking_service.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/design_tokens.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.themeController,
    required this.blockingService,
  });

  final ThemeController themeController;
  final AppBlockingService blockingService;

  static const _accents = <Color>[
    FfColors.mint,
    Color(0xFF60A5FA),
    Color(0xFFFBBF24),
    Color(0xFFF472B6),
  ];

  @override
  Widget build(BuildContext context) {
    final ThemeData t = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListenableBuilder(
        listenable: themeController,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(FfSpacing.md),
          children: [
            Text('Theme', style: t.textTheme.titleMedium),
            const SizedBox(height: FfSpacing.sm),
            Wrap(
              spacing: FfSpacing.sm,
              children: [
                for (final FfThemeKind k in FfThemeKind.values)
                  ChoiceChip(
                    label: Text(k.label),
                    selected: themeController.kind == k,
                    onSelected: (_) => themeController.setKind(k),
                  ),
              ],
            ),
            const SizedBox(height: FfSpacing.md),
            Text('Accent colour', style: t.textTheme.titleMedium),
            const SizedBox(height: FfSpacing.sm),
            Row(
              children: [
                for (final Color c in _accents)
                  Padding(
                    padding: const EdgeInsets.only(right: FfSpacing.md),
                    child: GestureDetector(
                      onTap: () => themeController.setAccent(c),
                      child: Semantics(
                        button: true,
                        label: 'Accent colour',
                        child: CircleAvatar(
                          backgroundColor: c,
                          radius: 18,
                          child: themeController.accent == c
                              ? const Icon(Icons.check, color: Colors.black)
                              : null,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: FfSpacing.lg),
            Text('App blocking diagnostics', style: t.textTheme.titleMedium),
            const SizedBox(height: FfSpacing.sm),
            FutureBuilder<BlockingCapability>(
              future: blockingService.getCapability(),
              builder: (context, snap) => Card(
                child: ListTile(
                  leading: const Icon(Icons.shield_outlined),
                  title: Text(snap.data?.status.name ?? 'checking...'),
                  subtitle: Text(snap.data?.message ?? ''),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
