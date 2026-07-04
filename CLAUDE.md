# Waya Project Guidelines

## Build & Run Commands
- Get dependencies: `flutter pub get` (run in root/packages/waya_core and apps/*)
- Run Build Runner: `dart run build_runner build --delete-conflicting-outputs`
- Run Client App: `cd apps/waya_client && flutter run`
- Run Driver App: `cd apps/waya_driver && flutter run`
- Run Business App: `cd apps/waya_business && flutter run`
- Run Tests: `flutter test`

## Architecture & Logic
- **Monorepo Structure**: Shared logic in `packages/waya_core`. Apps in `apps/`.
- **State Management**: Use Riverpod. Prefer `NotifierProvider` or `StateNotifierProvider`.
- **Clean Architecture**: Follow `domain` -> `data` -> `presentation` flow.
- **Models**: Use `@freezed` for all data models.
- **Firebase**: Use `waya_core/lib/core/firebase` for configuration.

## Coding Style
- **Naming**: `snake_case` for files, `PascalCase` for classes.
- **Imports**: Always use package imports: `import 'package:waya_core/...'`.
- **Widgets**: Split large widgets into smaller functional components.
- **Null Safety**: Strict null safety required.
- **Formatting**: Run `dart format .` before committing.
