# Farmar Hisab

Production Flutter app for farm accounting (Khedut Hisab).

## Tech Stack

- Flutter (Material 3)
- Riverpod (state management)
- GoRouter (navigation)
- Dio (HTTP client)
- Flutter Secure Storage (token persistence)
- Freezed + Json Serializable (models)

## Getting Started

```bash
cd farmar_hisab

# Install dependencies
flutter pub get

# Generate Freezed/JSON models (after model changes)
dart run build_runner build

# Run app (dev API)
flutter run --dart-define-from-file=env/dev.json

# Analyze & test
flutter analyze
flutter test
```

## Environment Config

Environment variables are loaded via dart defines:

| File | Purpose |
|------|---------|
| `env/dev.json` | Local development |
| `env/staging.json` | Staging API |
| `env/prod.json` | Production API |

**Android emulator:** use `http://10.0.2.2:8080/api/v1` as `BASE_URL` in `env/dev.json`.

## Auth Flow

1. **Splash** — restores session via `GET /auth/me` or routes to login/register
2. **Login** — mobile number → `POST /auth/send-otp`
3. **OTP** — 6-digit verify → `POST /auth/verify-otp`
4. **Register** (new users) — profile form → `POST /auth/complete-profile`
5. **Dashboard** — authenticated home with logout

Tokens stored in secure storage: `access_token`, `signup_token`, `pending_mobile`.

## Project Structure

```
lib/
├── core/           # Config, network, storage, theme, routes, widgets
├── features/       # Feature-first modules (auth, dashboard, farms, ...)
└── shared/         # Cross-feature widgets
```

See [docs/Farmar_Hisab_App_PRD.md](docs/Farmar_Hisab_App_PRD.md) for full product and API reference.

## Backend

Laravel API at `/api/v1` — see `backend-api/` in the monorepo.
