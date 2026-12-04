# Changelog

## [1.0.0-beta.1] — 2026-12-04

### Added

- xdelta3 delta patch from the original `Waffle.Fraudulence.dll` to the current API-compatible
  build.
- Linux and Windows apply scripts.
- SHA-256 manifest for the base DLL, patched DLL, patch, and distribution archive.

### Fixed in the patched DLL

- `UltrakillEvent.Invoke()` → `Invoke(string name = "")`.
- `EnemyTarget.PredictTargetPosition(float, bool)` → three-argument overload.
- Private `Machine.eid` / `Machine.anim` field access.
- Private `HookArm.caughtEid` field access.
- Private `RevolverBeam` layer-mask field access.
- Obsolete `MonoSingleton<T>.Instance` setter.

### Known issues

- Beta; in-game shooting after the latest API fixes is pending verification.
- The AngryLevelLoader certificate is invalid for modified binaries.
- Temporary `[FraudDiag]` logging is included.
