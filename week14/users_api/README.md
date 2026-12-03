# Ways to run the project
1. flutter run
2. flutter run --dart-define=USE_FAKES=true (no network)
3. flutter run --dart-define-from-file=env/local.json
4. flutter build apk --release --dart-define-from-file=env/prod.json