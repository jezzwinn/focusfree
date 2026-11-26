# Architecture
Feature-first Flutter app. Layers: `core` (theme, routing, platform services),
`data` (models, SQLite, repositories), `features/*` (screens), `shared/widgets`.

- Local-first: all core data in SQLite via `AppDatabase`. Migrations are
  numbered steps in `_migrate`; never edit past steps.
- Timer (Milestone 3) must store `started_at` timestamps and compute elapsed
  time from them, never from a running UI ticker, so it survives restarts.
- Platform code lives behind interfaces in `core/services/platform` and is
  bridged with MethodChannel `focusfree/app_blocking`.
- Cloud (Supabase) is optional and isolated; none is used yet.
- State management is deliberately minimal (ChangeNotifier). Revisit in M2.
