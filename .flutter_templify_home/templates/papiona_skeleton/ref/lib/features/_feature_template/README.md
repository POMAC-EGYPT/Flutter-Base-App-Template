## Feature Template

Copy this folder and rename it to your feature name:

`lib/features/_feature_template` → `lib/features/<feature_name>`

### Suggested layering

- `domain/`
  - `entities/`
  - `repositories/` (interfaces)
  - `use_cases/`
- `data_layer/`
  - `data_sources/` (remote/local)
  - `models/`
  - `repositories/` (implement domain repositories)
- `presentation/`
  - `screens/`
  - `view_models/` (state management)
  - `widgets/`

### Hook it into the app

Add navigation in `lib/core/routing/app_router.dart`.

