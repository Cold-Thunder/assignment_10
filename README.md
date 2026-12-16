# Notice 101

A one-screen notice board for students. Unread notices stand out, a tap opens a
notice in place and marks it read at once, and a failed save rolls back kindly.
English and Bangla, light and dark.

## How to run

```bash
flutter create . --project-name notice_101 --org com.example   # adds android/ios/web folders
rm -f test/widget_test.dart                                    # template test, not ours
flutter pub get
dart run build_runner build --delete-conflicting-outputs       # freezed + riverpod codegen
dart format .
flutter analyze
flutter test
flutter run
```

Generated files (`*.g.dart`, `*.freezed.dart`) are not committed.

## Checking the states

| State | How to see it |
| --- | --- |
| Loading | Start the app. Skeletons stay for 5 s (`AppConfig.mockLoadDelay`). |
| Empty | Bug icon (debug builds) > "Serve an empty list", then pull to refresh. Or comment out the notices in `assets/data/notices.json`. |
| Error | Bug icon > "Fail the next load", then pull to refresh or restart. Retry works on the next try. |
| Rollback | Bug icon > "Fail the next save", then open an unread notice. It flips back to unread and a snackbar offers Retry. |
| Caught up | Tap "Mark all read" and open the Unread chip. |

The app talks to a Dio mock adapter, not the network, so turning off the device
internet does not trigger the error state. The debug switch does the same job
and always works.

## Key decisions

- **Layers**: `features/notices/{data,domain,presentation}`. Widgets never import
  `data/`. `core/providers.dart` is the composition root that wires the mock
  adapter and repository, and the only place that knows both sides.
- **Mock API**: `MockNoticesAdapter` is a Dio `HttpClientAdapter` that serves
  `GET /notices[?filter=unread]`, `POST /notices/{id}/read` and
  `POST /notices/read-all` from `assets/data/notices.json`. Read flags live in
  memory and are saved to `shared_preferences`, so they survive a restart.
- **Optimistic updates** live in `NoticesController`: flip the flag, save, and
  restore on failure. A failure emits a one-shot `SaveFailedEvent` that the
  screen turns into a snackbar with Retry (no raw error text anywhere).
- **Double-tap protection**: ids with a save in flight are ignored, and so is
  Mark all read while it is running.
- **Unread without colour**: bold title, a "New" label with a dot, a thicker
  border. Read cards fade back and get a tick.
- **In-place open**: one card is open at a time. In the Unread filter the open
  card stays visible after it turns read, so it does not vanish while you read it.
- **Starter data**: it only has a time of day, so I added `days_ago` and `link`
  fields. The mock API turns them into real timestamps ("2 h ago", "Yesterday").
- **Theme**: colours come from the `ColorScheme` built from the suggested
  palette, spacing from an `AppSpacing` theme extension.
- **Text**: all user text is in `assets/translations/{en,bn}.json`. Numbers and
  weekdays use the current locale. The language toggle is in the header.
- **Delays**: 5 s for the list (brief), 0.6 s for saves so rollback is visible.

## File tour

- `lib/main.dart`, `lib/app/` - startup, `MaterialApp.router`, the single go_router route
- `lib/core/` - config, theme, debug switch, composition root (`providers.dart`)
- `features/notices/domain/` - `Notice` (freezed), failures, repository interface
- `features/notices/data/` - DTO, mock adapter, read-state store, repository
- `features/notices/presentation/` - controller, filters, board state, screen, widgets
- `test/notices_controller_test.dart` - optimistic update, rollback, retry, double tap

## What I cut

- Swipe to mark read/unread with undo (bonus).
- Opening attachment links (the chip shows a demo message).
- Widget and golden tests, and the integration test for restart persistence.
- Notices have no pagination, and the mock does not simulate slow or flaky networks beyond the debug switch.

## With more time

- Swipe actions with undo, and open links with `url_launcher`.
- Real connectivity detection for the error state.
- A widget test per state and a golden test per theme.
- Animate rows leaving the Unread filter, and a bigger text-scale pass for Bangla.
- Per-user read state on a real backend.

## AI usage log

All prompts are in [docs/AI_PROMPTS.md](docs/AI_PROMPTS.md).
