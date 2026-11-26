# Native app blocking requirements (Milestone 4)

## Android (Kotlin)
- `UsageStatsManager` only DETECTS the foreground app (needs the user to grant
  Usage Access in Settings; `PACKAGE_USAGE_STATS` cannot be requested at runtime).
  It does not block anything.
- Blocking options, each with trade-offs:
  1. Foreground service polling usage stats + a full-screen blocking activity
     or overlay (`SYSTEM_ALERT_WINDOW` "display over other apps" permission).
     Needs a persistent notification and has battery cost.
  2. `AccessibilityService`: most reliable, but Google Play restricts it to
     genuine accessibility use and requires a Permission Declaration and
     prominent disclosure. Not assumed approved.
- Avoid `QUERY_ALL_PACKAGES` (restricted by Play). Use `<queries>` with the
  launcher intent to list launchable apps.
- Strict mode: Android offers no consumer API to prevent uninstall; only
  device-admin/MDM. Any "strict mode" must be documented as best-effort.
- Diagnostics screen must show: permission states, OEM battery-killer risk,
  service running or not.

## iOS (Swift) - requires a Mac, Xcode, real device
- Frameworks: FamilyControls, ManagedSettings, DeviceActivity.
- Targets: main app + DeviceActivityMonitor extension + ShieldConfiguration
  extension + ShieldAction extension; share state via an App Group.
- Entitlement `com.apple.developer.family-controls`: development use works with
  the capability enabled; App Store/TestFlight distribution needs Apple's
  approval via their Family Controls distribution request form. Not assumed
  approved. Does not work in the Simulator.
- Authorization: `AuthorizationCenter.shared.requestAuthorization(for: .individual)`;
  handle denial/revocation.
- `FamilyActivityPicker` returns opaque tokens; the app cannot read app names.

## Fallback
If blocking is unavailable or permission denied, the focus session still runs and
the UI says exactly why blocking is off.
