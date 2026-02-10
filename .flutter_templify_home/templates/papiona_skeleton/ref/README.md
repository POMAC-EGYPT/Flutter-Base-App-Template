## {{project_name}}

This project was generated from the **Papiona Flutter Skeleton** template using [`flutter_templify`](https://pub.dev/packages/flutter_templify).

### Structure

- `lib/app/`: App bootstrap (`MaterialApp.router`, localization, theme)
- `lib/core/`: Shared building blocks (routing, theme, utilities)
- `lib/core/network/`: Core Dio client + Riverpod providers
- `lib/features/`: Feature modules (start with `home/`)
  - Copy `_feature_template/` to start a new feature
- `assets/translations/`: Localization JSON files for `easy_localization`

### Networking (Dio)

- Update your API base url in `lib/core/network/api_config.dart`
- Use `coreDioClientProvider` (or `dioProvider`) from `lib/core/network/network.dart`

### Run

```bash
flutter pub get
flutter run
```

### Feature implementation flow

1. Copy `lib/features/_feature_template` → `lib/features/<feature_name>`
2. Implement **domain → data_layer → presentation**
3. Add a route in `lib/core/routing/app_router.dart`

