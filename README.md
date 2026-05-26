# moducore_platform_flutter

This project defaults to `macOS` for local development.

## Quick Start

Run the app on macOS:

```bash
./run_flutter.sh
```

Auto hot reload on save:

```bash
./watch_flutter.sh
```

Run other targets when needed:

```bash
./run_flutter.sh ios
./run_flutter.sh android
./run_flutter.sh chrome
./watch_flutter.sh ios
```

Run a release build:

```bash
./run_flutter.sh --release
```

Check the environment:

```bash
./run_flutter.sh --check
```

## Notes

- The Flutter SDK is installed in `.tool/flutter-sdk/flutter`.
- `macOS` is the fastest path for everyday UI work and layout iteration.
- Use `iOS` and `Android` only when you need platform-specific validation.

## Structure Rules

- Development structure is index-first and module-first.
- Read: `lib/STRUCTURE_RULES.md`
- Project runtime rule (env-driven project switch): `projects/PROJECT_RUNTIME_RULES.md`
