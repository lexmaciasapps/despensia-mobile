# Despensia Mobile

Flutter app for inventory management. Connects to the despensia-backend REST API (OpenAPI spec at `lib/src/api/openapi.yaml`).

## Setup

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs  # generates API clients from OpenAPI spec
flutter run
```

## Architecture

- **`lib/config/app_config.dart`** — Backend URL configuration (change for prod)
- **`lib/src/api/`** — Dio client + generated Retrofit/OpenAPI Dart models
- **`lib/features/auth/`** — Authentication service + user model
- **`lib/features/products/`** — Product catalog features
- **`lib/features/inventory/`** — Inventory management features

## API Integration

The backend OpenAPI spec is at `openapi.yaml`. To regenerate Dart clients:

```bash
# Option 1: openapi-generator-cli (recommended for Dart)
docker run --rm -v $(pwd)/lib/src/api:/local openapitools/openapi-generator-cli generate \
  -i /local/openapi.yaml \
  -g dart \
  -o /local/generated/

# Option 2: retrofit_generator (requires build_runner)
dart run retrofit_generator \
  --input-path=lib/src/api/openapi.yaml \
  --output-path=lib/src/api/generated/
```

## Notes

- JWT token generation is deferred — `UserModel.token` is nullable for now.
- Backend runs on port 8080 by default; update `AppConfig.apiUrl` if needed.
