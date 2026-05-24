# Product Requirements Document (PRD): Farmar Hisab — Mobile App

> **Companion document:** Backend API PRD is at `backend-api/docs/Farm_Ledger_App_PRD.md`  
> **Purpose of this file:** Share with AI assistants (ChatGPT, Cursor, etc.) to plan and implement the Flutter mobile app in sync with the Laravel backend.

---

## 1. Product Overview

**App Name:** Farmar Hisab (Flutter project: `farmar_hisab`)

**Related Names (product family):** Farm Hisab, Khedut Ledger, Farm Khata, Majur Hisab, ખેડૂત હિસાબ, ખેતર ખાતું

**Target Audience:** Indian (specifically Gujarati) farmers and farm owners.

**Primary Platform:** Mobile Application (Android/iOS), optimized for mid-to-low tier devices.

**Core Purpose:** Digitize the traditional farm accounting notebook (*Chopda*). Provide a simple, season-wise ledger for farm expenses, crop income, labour share (percentage-based), and cash advances (*Upad*).

**Farm / Field Support:** Multiple farms/fields per user with optional farm-wise tracking. Farms are simple agricultural plots — not complex land records.

**Examples of farm names:** "Ghar nu Khetar", "Kuva Valu", "Nadi Pase"

**MVP principle:** If the user has only one farm, the app **auto-selects** it. Farm selection stays **optional**. The experience must remain as simple as a paper notebook.

---

## 2. Problem Statement

Farmers currently manage accounts manually in notebooks. The mobile app must solve:

* **Complex Labour Accounting:** Percentage-based income shares across crops and seasons.
* **Upad (Advance) Tracking:** Cash advances to labourers, deducted at settlement.
* **Season/Crop Confusion:** Separate expenses and income by season and crop.
* **Multi-Field Confusion:** See which field earned more or cost more.
* **Changing Share Rates:** Share % varies by season + crop (e.g., Kapas 23% in 2024, 25% in 2025).
* **Data Loss:** Paper notebooks get damaged; generic business apps don't understand farm seasons or labour sharing.

---

## 3. Technical Architecture (Mobile)

### 3.1 Stack

| Layer | Technology | Status |
|-------|------------|--------|
| **Framework** | Flutter (latest stable, Dart 3.12+) | ✅ Setup |
| **State Management** | Riverpod (`flutter_riverpod`) | ✅ Setup |
| **Navigation** | GoRouter | ✅ Setup |
| **HTTP Client** | Dio | ✅ Setup |
| **Token Storage** | Flutter Secure Storage | ✅ Setup |
| **Models** | Freezed + Json Serializable | ✅ Setup (envelope only) |
| **Typography** | Google Fonts (Inter) | ✅ Setup |
| **UI** | Material 3, light theme only | ✅ Setup |
| **Local Database** | Isar or Hive (offline-first) | ⬜ Not started |
| **Localization** | flutter_localizations / intl | ⬜ Not started |

### 3.2 Backend Integration

| Item | Value |
|------|-------|
| **Backend** | Laravel 12 + MySQL |
| **API Prefix** | `/api/v1` |
| **Auth** | Laravel Sanctum (Bearer tokens — **not JWT**) |
| **Login Flow** | Mobile + OTP → access token OR signup temp token → complete profile |
| **Response Envelope** | `{ success, message, data, errors?, meta? }` |
| **Dev Base URL** | `http://localhost:8080/api/v1` |

### 3.3 Architecture Pattern

**Feature-First + Clean Architecture**

```
Presentation (Screens, Widgets, Providers)
        ↓
Domain (Entities, Repository Interfaces, Use Cases)
        ↓
Data (Models, DataSources, Repository Implementations)
        ↓
Core (Network, Storage, Theme, Routes, Constants)
```

**Dependency rule:** Features depend on `core/` and `shared/`. No feature-to-feature imports.

### 3.4 Domain Hierarchy (same as backend)

```
User
 ├── Farms/Fields
 ├── Labours
 └── Seasons
      ├── Crops
      │    └── season_crop_labour_shares (default % per season + crop)
      └── Transactions
           └── Labour Ledger
```

| Entity | Scope | Mobile UX Notes |
|--------|-------|-----------------|
| **Farm/Field** | Long-term | CRUD screens; auto-select if only one |
| **Labour** | Long-term | CRUD + assign to farms (persistent) |
| **Season** | Accounting period | Active/Closed; one active per user |
| **Crop** | Season-scoped | Optional farm link; default share % |
| **Expense / Income / Upad** | Season-scoped | Optional farm link |
| **Labour Ledger** | Computed view | From API; filter by farm |

### 3.5 Income Distribution Logic (must match backend)

Labour share is defined at **Season + Crop** level, not per labourer.

**When owner adds income on mobile:**

1. Select **season**
2. Select **crop**
3. App **auto-loads** default labour share % from API
4. User may **manually override** % for this entry
5. App **calculates** labour share amount and owner profit
6. Total labour share credited to farm-assigned labourers (equal split by default)

---

## 4. Project Structure (Current)

```
farmar_hisab/
├── env/
│   ├── dev.json              # Dart defines (local dev)
│   ├── dev.json.example
│   ├── staging.json
│   └── prod.json
├── lib/
│   ├── main.dart             # ProviderScope bootstrap
│   ├── app.dart              # MaterialApp.router
│   ├── core/
│   │   ├── config/           # AppConfig, Environment
│   │   ├── constants/        # App, API, storage keys
│   │   ├── theme/            # Colors, typography, spacing, ThemeData
│   │   ├── network/          # Dio, ApiException, ApiResponse, interceptors
│   │   ├── storage/          # SecureStorageService
│   │   ├── routes/           # GoRouter, RoutePaths
│   │   ├── widgets/          # PrimaryButton, CustomTextField, etc.
│   │   └── utils/            # Responsive, context extensions
│   ├── features/
│   │   ├── auth/             # data/ domain/ presentation/
│   │   ├── dashboard/
│   │   ├── farms/
│   │   ├── labour/
│   │   ├── transactions/
│   │   └── reports/
│   └── shared/
│       └── widgets/
└── test/
    └── widget_test.dart
```

---

## 5. Core Features & Functional Requirements (Mobile MVP)

### 5.1 Authentication & Onboarding

| Requirement | Backend API | Mobile Status |
|-------------|-------------|---------------|
| Enter 10-digit mobile | `POST /auth/send-otp` | ✅ Wired |
| Verify OTP | `POST /auth/verify-otp` | ✅ Wired |
| New user → complete profile | `POST /auth/complete-profile` (signup token) | ✅ Wired |
| Existing user → dashboard | Returns access token + user | ✅ Wired |
| Persistent session | Secure storage | ✅ Service ready |
| Logout | `POST /auth/logout` | ✅ Wired |
| Get current user | `GET /auth/me` | ✅ Wired |

**Auth token types (Sanctum):**

| Token | Ability | Used For |
|-------|---------|----------|
| `temp_token` | signup | Complete profile after OTP (new user) |
| `token` | access | All authenticated API calls |

### 5.2 Dashboard (Home)

* Show active season summary (income, expense, pending settlements).
* Quick actions: Add Expense, Add Income, Add Upad.
* Farm selector (hidden if single farm).
* **Status:** Placeholder screen only ("Dashboard coming soon").

### 5.3 Farm / Field Management

| Action | Backend API | Mobile Status |
|--------|-------------|---------------|
| List farms | `GET /farms` | ⬜ Not started |
| Add farm | `POST /farms` | ⬜ Not started |
| Edit farm | `PUT /farms/{id}` | ⬜ Not started |
| Delete farm | `DELETE /farms/{id}` | ⬜ Not started |
| Assign labourers | `GET/POST /farms/{id}/labours` | ⬜ Not started |

**Fields:** Name (required), Area in Vigha (optional).

**UX:** Single farm → auto-select everywhere. Multiple farms → simple picker.

### 5.4 Labour Management

| Action | Backend API | Mobile Status |
|--------|-------------|---------------|
| List labours | `GET /labours` | ⬜ Not started |
| CRUD labours | `POST/PUT/DELETE /labours` | ⬜ Not started |
| Farm assignment | via farm endpoints | ⬜ Not started |
| Labour ledger | `GET /labours/{id}/ledger` | ⬜ Not started |
| Labour summary | `GET /labours/{id}/summary` | ⬜ Not started |

**Labour profile:** Name, Mobile, Village. **No default share % on profile.**

### 5.5 Season Management

| Action | Backend API | Mobile Status |
|--------|-------------|---------------|
| List seasons | `GET /seasons` | ⬜ Not started |
| Create season | `POST /seasons` | ⬜ Not started |
| Get active season | `GET /seasons/active` | ⬜ Not started |
| Close season | `POST /seasons/{id}/close` | ⬜ Not started |

**States:** `active` | `closed`. One active season per user.

### 5.6 Crop Management

| Action | Backend API | Mobile Status |
|--------|-------------|---------------|
| List/create/edit/delete crops | `/crops` | ⬜ Not started |
| Set season+crop share % | `/seasons/{season}/crop-shares` | ⬜ Not started |

**Units:** Vigha (area), Man (20kg), Quintal (100kg).

### 5.7 Financial Transactions

| Type | Backend API | Mobile Status |
|------|-------------|---------------|
| Owner expense | `POST /expenses` | ⬜ Not started |
| Labour expense | `POST /expenses` (labour type) | ⬜ Not started |
| Crop income + share calc | `POST /incomes` | ⬜ Not started |
| Upad (advance) | `/labour-advances` | ⬜ Not started |

All support optional `farm_id`. Auto-set when user has one farm.

### 5.8 Settlement & Reports

| Feature | Backend API | Mobile Status |
|---------|-------------|---------------|
| Season summary | Reports API (pending) | ⬜ Not started |
| Farm-wise profit/expense/income | Reports API (pending) | ⬜ Not started |
| Labour settlement | Ledger + summary APIs | ⬜ Not started |
| PDF export + WhatsApp share | Future | ⬜ Not started |

**Settlement formula:** `Net Payable = (Total Income Share) - (Total Upad + Labour Expenses)`

---

## 6. Navigation & Screen Map

### 6.1 Current Routes (Implemented)

| Route | Screen | Status |
|-------|--------|--------|
| `/` | SplashScreen | ✅ Placeholder |
| `/login` | LoginScreen | ✅ Placeholder |
| `/otp` | OtpScreen | ✅ Placeholder (receives mobile via `extra`) |
| `/register` | RegisterScreen | ✅ Placeholder |
| `/dashboard` | DashboardScreen | ✅ Placeholder |

### 6.2 Planned Routes (Not Yet Created)

| Route | Screen | Feature |
|-------|--------|---------|
| `/farms` | FarmListScreen | Farms |
| `/farms/add` | AddFarmScreen | Farms |
| `/farms/:id` | FarmDetailScreen | Farms + labour assignment |
| `/labours` | LabourListScreen | Labour |
| `/labours/:id` | LabourDetailScreen | Labour + ledger |
| `/seasons` | SeasonListScreen | Seasons |
| `/seasons/:id` | SeasonDetailScreen | Season overview |
| `/crops` | CropListScreen | Crops (within season) |
| `/expenses/add` | AddExpenseScreen | Transactions |
| `/incomes/add` | AddIncomeScreen | Transactions |
| `/upad/add` | AddUpadScreen | Transactions |
| `/reports` | ReportsScreen | Reports |
| `/settings` | SettingsScreen | Profile, logout, language |

### 6.3 Auth Flow (Target)

```
Splash
  ├── has access token → Dashboard
  └── no token → Login
        └── Send OTP → OTP Screen
              ├── existing user → save access token → Dashboard
              └── new user → save signup token → Register → access token → Dashboard
```

---

## 7. UI/UX & Design System

### 7.1 Theme (Implemented)

| Token | Value | Usage |
|-------|-------|-------|
| Primary Green | `#2E7D32` | Buttons, accents, AppBar |
| Primary Light | `#4CAF50` | Secondary accents |
| Primary Dark | `#1B5E20` | Deep emphasis |
| Background | `#FAFAFA` | Scaffold |
| Surface / Card | `#FFFFFF` | Cards, inputs |
| Text Primary | `#1A1A1A` | Headings, body |
| Text Secondary | `#6B7280` | Hints, subtitles |
| Error | `#DC2626` | Validation errors |
| Success | `#16A34A` | Positive states |

**Typography:** Inter (Google Fonts)  
**Border Radius:** 8–16px (cards 12, buttons 16, inputs 12)  
**Material 3:** Enabled, light theme only for now

### 7.2 Transaction Color System (Planned — align with backend PRD)

| Type | Color | Hex |
|------|-------|-----|
| Income / Credits | Forest Green | `#1B5E20` |
| Expense / Debits | Crimson Red | `#B71C1C` |
| Upad (Advances) | Cobalt Blue | `#0D47A1` |

### 7.3 Reusable Widgets (Implemented)

| Widget | File | Purpose |
|--------|------|---------|
| `PrimaryButton` | `core/widgets/primary_button.dart` | Main CTAs with loading state |
| `CustomTextField` | `core/widgets/custom_text_field.dart` | Themed form inputs |
| `LoadingWidget` | `core/widgets/loading_widget.dart` | Async loading states |
| `EmptyStateWidget` | `core/widgets/empty_state_widget.dart` | Empty lists / coming soon |

### 7.4 Localization (Planned)

* **Languages:** English, Gujarati, Hindi
* **Native terms:** Season = સીઝન, Farm = ખેતર, Upad = ઉપાડ, Hisab = હિસાબ, Labour = મજૂર, Share = ભાગ/ટકા
* **UX:** Large touch targets, numeric keypads, outdoor-readable fonts

---

## 8. Network & Data Layer (Implemented Foundation)

### 8.1 Environment Config

Run with dart defines:

```bash
flutter run --dart-define-from-file=env/dev.json
```

| Define | Dev Default | Purpose |
|--------|-------------|---------|
| `ENV` | `dev` | Environment name |
| `BASE_URL` | `http://localhost:8080/api/v1` | API base URL |
| `CONNECT_TIMEOUT_MS` | `30000` | Connection timeout |
| `RECEIVE_TIMEOUT_MS` | `30000` | Receive timeout |
| `ENABLE_NETWORK_LOGS` | `true` | Dio request/response logs |

### 8.2 Dio Setup

* **Interceptors:** LoggingInterceptor → AuthInterceptor
* **Auth header:** `Authorization: Bearer {token}` (access or signup token)
* **Public routes (no auth):** `/auth/send-otp`, `/auth/verify-otp`
* **401 handling:** Clears stored tokens

### 8.3 Secure Storage Keys

| Key | Purpose |
|-----|---------|
| `access_token` | Logged-in session |
| `signup_token` | Temporary token for profile completion |

### 8.4 API Exception Types

| Exception | When |
|-----------|------|
| `NetworkException` | Timeout, no connectivity |
| `UnauthorizedException` | 401 |
| `ValidationException` | 422 with field errors |
| `ServerException` | 5xx |
| `UnknownApiException` | Other errors |

### 8.5 ApiResponse Model (Freezed)

```dart
ApiResponse<T> {
  bool success;
  String message;
  T? data;
  Map<String, dynamic>? errors;
}
```

---

## 9. Riverpod Providers (Current)

| Provider | Type | Location | Status |
|----------|------|----------|--------|
| `appConfigProvider` | `AppConfig` | `core/config/app_config.dart` | ✅ |
| `secureStorageProvider` | `SecureStorageService` | `core/storage/secure_storage_service.dart` | ✅ |
| `dioProvider` | `Dio` | `core/network/dio_client.dart` | ✅ |
| `routerProvider` | `GoRouter` | `core/routes/app_router.dart` | ✅ |
| `authRepositoryProvider` | `AuthRepository` | `features/auth/presentation/providers/auth_providers.dart` | ✅ |
| `authNotifierProvider` | `AuthState` | `features/auth/presentation/providers/auth_providers.dart` | ✅ |
| `currentUserProvider` | `User?` | `features/auth/presentation/providers/auth_providers.dart` | ✅ |

**Planned providers (per feature):**
* `farmsProvider`, `laboursProvider`, `seasonsProvider`
* `activeSeasonProvider`
* `expensesProvider`, `incomesProvider`, `upadProvider`

---

## 10. MVP Scope (Mobile)

### 10.1 In MVP

| Feature | Priority |
|---------|----------|
| OTP login + profile completion | P0 |
| Dashboard with active season summary | P0 |
| Farm CRUD + auto-select | P0 |
| Labour CRUD + farm assignment | P0 |
| Season create/list/close | P0 |
| Crop CRUD + season+crop share % | P0 |
| Expense entry (owner + labour) | P0 |
| Income entry with auto share calculation | P0 |
| Upad entry | P0 |
| Labour ledger view | P1 |
| Basic season + farm reports | P1 |
| Gujarati UI strings | P1 |

### 10.2 Recommended Mobile Build Order

1. ✅ **Project foundation** — architecture, theme, routing, network, storage
2. ✅ **Auth module** — wire OTP APIs, auth state, session persistence
3. ⬜ **Dashboard shell** — bottom nav or drawer, active season context
4. ⬜ **Farms module** — list, add, edit, delete, labour assignment
5. ⬜ **Labours module** — list, add, edit, delete
6. ⬜ **Seasons module** — create, list, close, active season selector
7. ⬜ **Crops module** — CRUD within season + share % config
8. ⬜ **Transactions** — expense, income (with share calc UI), upad
9. ⬜ **Labour ledger & settlement** — ledger screen, summary cards
10. ⬜ **Reports** — season summary, farm-wise breakdown
11. ⬜ **Offline-first** — local DB + sync (post-MVP or parallel if needed)
12. ⬜ **Localization** — Gujarati + Hindi

### 10.3 Out of MVP (Mobile)

* Dark theme
* Voice entry
* Advanced analytics charts
* Multi-device sync indicators
* Custom weighted labour splits
* GPS / maps on farms

---

## 11. Implementation Progress Tracker

**Status legend:** ✅ Completed · ⬜ Remaining · 🔄 In progress

### 11.1 App Foundation

| # | Module | Status | Notes |
|---|--------|--------|-------|
| 1 | Flutter project scaffold | ✅ Completed | Flutter 3.44, Dart 3.12 |
| 2 | Feature-first folder structure | ✅ Completed | auth, dashboard, farms, labour, transactions, reports |
| 3 | Riverpod setup | ✅ Completed | ProviderScope, core providers |
| 4 | GoRouter setup | ✅ Completed | 5 placeholder routes |
| 5 | Dio + interceptors | ✅ Completed | Auth + logging |
| 6 | Environment config (dart defines) | ✅ Completed | dev/staging/prod JSON |
| 7 | Secure storage service | ✅ Completed | access + signup tokens |
| 8 | Material 3 theme | ✅ Completed | Green agriculture theme, Inter font |
| 9 | Reusable widgets | ✅ Completed | Button, TextField, Loading, EmptyState |
| 10 | API exception handling | ✅ Completed | Typed exceptions |
| 11 | ApiResponse Freezed model | ✅ Completed | Generic envelope |
| 12 | Responsive utilities | ✅ Completed | Mobile/tablet/desktop breakpoints |
| 13 | Widget smoke test | ✅ Completed | App builds test |
| 14 | VS Code launch configs | ✅ Completed | Dev/staging/prod |

### 11.2 Feature Modules

| # | Module | PRD Section | Status | Notes |
|---|--------|-------------|--------|-------|
| 1 | **Auth — UI** | §5.1 | ✅ Completed | Splash, Login, OTP (6-box), Register |
| 2 | **Auth — API integration** | §5.1 | ✅ Completed | send-otp, verify-otp, complete-profile, me, logout |
| 3 | **Auth — state management** | §5.1 | ✅ Completed | AuthNotifier, session restore, router guards |
| 4 | **Dashboard** | §5.2 | 🔄 In progress | Placeholder with logout |
| 5 | **Farms** | §5.3 | ⬜ Remaining | CRUD + labour assignment UI |
| 6 | **Labours** | §5.4 | ⬜ Remaining | CRUD + ledger view |
| 7 | **Seasons** | §5.5 | ⬜ Remaining | Create, list, close, active selector |
| 8 | **Crops + share %** | §5.6 | ⬜ Remaining | CRUD + season_crop_labour_shares UI |
| 9 | **Expenses** | §5.7 | ⬜ Remaining | Owner + labour expense forms |
| 10 | **Income + share calc** | §5.7 | ⬜ Remaining | Auto-load %, override, calculate |
| 11 | **Upad** | §5.7 | ⬜ Remaining | Advance entry form |
| 12 | **Settlement UI** | §5.8 | ⬜ Remaining | Labour net payable display |
| 13 | **Reports** | §5.8 | ⬜ Remaining | Depends on backend reports API |
| 14 | **Offline-first sync** | §3.1 | ⬜ Remaining | Isar/Hive + sync worker |
| 15 | **Localization (GU/HI/EN)** | §7.4 | ⬜ Remaining | |

### 11.3 Completion Summary

| Area | Completed | Remaining | Progress |
|------|-----------|-----------|----------|
| **App foundation** | 14 | 0 | 100% |
| **Feature modules** | 3 | 12 | ~20% |
| **Overall mobile MVP** | — | — | **~25%** |

*Backend API is ~80% complete. Mobile foundation is ready; feature implementation is the next phase.*

---

## 12. Backend API Quick Reference (for Mobile Integration)

All routes require `Accept: application/json`. Authenticated routes need `Authorization: Bearer {access_token}`.

### Auth

| Method | Path | Auth | Body |
|--------|------|------|------|
| POST | `/auth/send-otp` | Public | `{ mobile }` |
| POST | `/auth/verify-otp` | Public | `{ mobile, otp }` |
| POST | `/auth/complete-profile` | Signup token | `{ name, state, city, pincode }` |
| GET | `/auth/me` | Access token | — |
| POST | `/auth/logout` | Access token | — |

### Farms

| Method | Path |
|--------|------|
| GET/POST | `/farms` |
| GET/PUT/DELETE | `/farms/{id}` |
| GET/POST | `/farms/{id}/labours` |

### Labours

| Method | Path |
|--------|------|
| GET/POST | `/labours` |
| GET/PUT/DELETE | `/labours/{id}` |
| GET | `/labours/{id}/ledger` |
| GET | `/labours/{id}/summary` |

### Seasons & Crops

| Method | Path |
|--------|------|
| GET/POST | `/seasons` |
| GET | `/seasons/active` |
| POST | `/seasons/{id}/close` |
| GET/POST/PUT/DELETE | `/crops` |
| GET/POST/PUT | `/seasons/{season}/crop-shares` |

### Transactions

| Method | Path |
|--------|------|
| GET/POST/PUT/DELETE | `/expenses` |
| GET/POST/PUT/DELETE | `/incomes` |
| GET/POST/PUT/DELETE | `/labour-advances` |

---

## 13. Suggested Next Step for AI Assistants

When continuing development, use this prompt context:

> **Project:** Farmar Hisab Flutter app (`farmar_hisab/`)  
> **Architecture:** Feature-first Clean Architecture + Riverpod + GoRouter + Dio  
> **Foundation:** Complete (theme, routing, network, storage, placeholder auth screens)  
> **Backend:** Laravel Sanctum OTP auth at `/api/v1` (~80% MVP done)  
> **Next priority:** Implement Auth feature end-to-end (data layer → domain → presentation)  
> **Reference:** Backend PRD at `backend-api/docs/Farm_Ledger_App_PRD.md`

### Auth module implementation checklist (recommended first task)

1. Create Freezed models: `User`, `AuthTokenResponse`, `SendOtpResponse`, `VerifyOtpResponse`
2. Create `AuthRemoteDataSource` using `dioProvider`
3. Create `AuthRepository` interface (domain) + implementation (data)
4. Create `AuthNotifier` / `authStateProvider` with states: unauthenticated, signupPending, authenticated
5. Wire LoginScreen → call send-otp → navigate to OTP
6. Wire OtpScreen → call verify-otp → route to Register or Dashboard based on `is_new_user`
7. Wire RegisterScreen → call complete-profile with signup token
8. Update SplashScreen to use auth state provider
9. Add router redirect guard for protected routes
10. Add logout action on dashboard/settings

---

## 14. Future Phases (Out of MVP)

* **Phase 2:** Offline-first with Isar/Hive, background sync, WhatsApp PDF share, farm comparison charts
* **Phase 3:** Voice entry, market price integrations, expense-sharing partner (Bhagiya) system, dark theme

---

## 15. How to Run & Develop

```bash
cd farmar_hisab

# Install dependencies
flutter pub get

# Run code generation (after adding Freezed models)
dart run build_runner build

# Run app (dev API)
flutter run --dart-define-from-file=env/dev.json

# Analyze & test
flutter analyze
flutter test
```

**Android emulator note:** Use `10.0.2.2:8080` instead of `localhost:8080` for API base URL.

---

*Last updated: May 2026 — Foundation complete; feature implementation pending.*
