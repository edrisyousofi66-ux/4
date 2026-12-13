# RATE NOW - Stage 1 (structure, theme, languages, rate domain model)

Status: written but NOT yet compiled or tested by the author (no Flutter SDK
was available). Run the commands in the chat instructions and report any
analyzer or test output.

## What exists
- Feature-first structure (app/, core/, features/, l10n/)
- Material 3 light/dark theme, RTL/LTR for fa, fa-AF (Dari), ps, en
- Settings: language and theme, persisted on the device
- Rate domain model with rules that forbid invented data
- Home page: honest "information not available" cards (no rate source yet)

## Deliberate decisions
- Strings are typed Dart classes (no ARB/gen-l10n) so there is no code
  generation step whose output depends on the Flutter version.
- Models are plain immutable Dart (no Freezed yet); Freezed + JSON
  serialization are added with the data layer (stage 4) when needed.
- Only packages used in this stage are added: flutter_riverpod, go_router,
  shared_preferences, flutter_localizations.
- Pashto and Dari strings need review by native speakers before release.

## Review log (revision 2)
- The ZIP the user mentioned was not received; the only code reviewed is this
  package. No Flutter SDK was available: analyze/test/build were NOT run.
- Static checks run: bracket balance, import targets exist, package imports
  only. All passed. Number formatting logic was cross-checked against an
  equivalent script; expected values in tests match.
- Fixed: redundant `dart:ui` import in lib/l10n/app_strings.dart.
- Added: tool/run_checks.cmd (collects version, pubspec, analyze and test
  output into stage1_report.txt).
- Known unverified assumptions: Flutter >= 3.27 / Dart 3; Material
  localizations include Pashto (ps); widget tests fit in a 360x800 viewport.
- Architecture seam for later stages: `featuredRatesProvider` is the single
  place the data layer replaces; UI needs no change.
