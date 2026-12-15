# OfficePlus

OfficePlus is an application for controlling and renting shared workspaces. Members book a desk, room or storage unit from a mobile app, pay for it, and operate the space's connected devices (lights and locks) by scanning a QR code. Admins manage everything from a web panel.

The project is split into two platforms:

| Platform | Folder | Stack | Purpose |
|---|---|---|---|
| Backend + admin panel | `officeplus-web` | Laravel 10, PHP 8.1+, MySQL, Blade, Tailwind CSS, Vite | Admin panel and REST API |
| Mobile app | `officeplus-mobile` | Flutter (Dart SDK >=3.1.2 <4.0.0) | Member-facing client |

Design diagrams (domain model and sequence diagram) live in `officeplus-uml`.

## Project Details

### Features

**Mobile app (members)**
- Phone number registration with OTP verification (delivered via Twilio SMS), login and token refresh
- Browse and scan a location QR code to view its details and start a subscription
- Create hourly or daily subscriptions for a location
- Pay by cash, with a payment success/failure flow
- View active subscriptions and invoices
- Toggle devices (lights, locks) at a subscribed location by scanning a device QR code
- Local notifications, secure token storage and English localization

**Admin panel (web)**
- Session-based login for admin accounts
- Dashboard overview
- CRUD and search for users, locations, devices and invoices
- Activate or deactivate users, locations and devices
- Mark transactions as paid or refunded
- Mark invoices as paid and print them as PDF (DomPDF)

### Tech Stack

**Backend**
- Laravel 10 (PHP ^8.1)
- Authentication: session guard (`web`) for the admin panel, JWT guard (`api`) via `tymon/jwt-auth` for the mobile API
- SMS/OTP: `twilio/sdk`
- PDF invoices: `barryvdh/laravel-dompdf`
- Frontend assets: Vite, Tailwind CSS, `qrcode`
- Local environment: Docker Compose / Laravel Sail (PHP 8.2 runtime, MySQL 8)

**Mobile**
- Flutter with `http`, `flutter_secure_storage`, `mobile_scanner`, `flutter_local_notifications`, `google_fonts`, `intl`, `percent_indicator`, `fluttertoast`
- Targets: Android, iOS, web, Linux, macOS, Windows (platform folders are included)

### Domain Model

| Entity | Key fields |
|---|---|
| `users` | name, email, phone, password, type (admin / member), active, phone verification |
| `locations` | title, address, latitude/longitude, type (`DESK`, `ROOM`, `STORAGE`), state (`AVAILABLE`, `OCCUPIED`, `MAINTENANCE`), hourly and daily rate, active |
| `subscriptions` | user, location, duration, duration unit (`HOUR`, `DAY`), expiry date, active |
| `transactions` | subscription, transaction code, amount, state (`PAID`, `PENDING`, `FAILED`, `REFUNDED`), mode (`MIDTRANS`, `CREDIT`, `DEBIT`, `CASH`) |
| `invoices` | subscription, user, total, paid |
| `devices` | location, code, type (`LIGHT`, `LOCK`), status, active |
| `registration_otp` | user, code, expiry |

### API Overview

Base path: `/api`. Endpoints marked 🔒 require a JWT bearer token.

| Resource | Endpoints |
|---|---|
| `auth` | `POST /login`, `POST /register`, `POST /{id}/verify`, `POST /{id}/resend`, 🔒 `GET /profile`, 🔒 `POST /logout`, 🔒 `POST /refresh` |
| `subscriptions` | 🔒 `GET /`, 🔒 `POST /` |
| `transactions` | 🔒 `POST /` |
| `locations` | 🔒 `GET /{id}`, 🔒 `PATCH /{id}/maintenance` |
| `invoices` | 🔒 `GET /` |
| `devices` | `GET /{code}`, 🔒 `GET /{deviceId}/toggle-state` |

The admin panel routes are defined in `officeplus-web/routes/web.php`.

## Folder Structure

```
officeplus-prime/
├── README.md
├── officeplus-web/                 # Laravel backend + admin panel
│   ├── app/
│   │   ├── Http/
│   │   │   ├── Controllers/        # Auth, Dash, Device, Invoice, Location, Login, Subscription, Transaction, User
│   │   │   ├── Middleware/
│   │   │   └── Resources/
│   │   ├── Interfaces/
│   │   ├── Models/                 # Badge, Device, Invoice, Location, Message, Subscription, Transaction, User
│   │   ├── Providers/
│   │   └── Traits/
│   ├── bootstrap/
│   ├── config/                     # includes jwt.php
│   ├── database/
│   │   ├── factories/
│   │   ├── migrations/
│   │   └── seeders/                # User, Location, Device, Subscription, Invoice, Transaction
│   ├── public/                     # web root (avatars/ and products/ are symlinks into storage)
│   ├── resources/
│   │   ├── css/  js/  img/
│   │   └── views/                  # auth, components, layouts, pages (Blade templates)
│   ├── routes/                     # api.php, web.php, ...
│   ├── storage/
│   ├── tests/                      # Feature, Unit
│   ├── .env.example
│   ├── composer.json
│   ├── docker-compose.yml          # Docker Compose / Laravel Sail definition (app + MySQL)
│   ├── package.json
│   ├── tailwind.config.js
│   └── vite.config.js
├── officeplus-mobile/              # Flutter app
│   ├── lib/
│   │   ├── main.dart
│   │   └── src/
│   │       ├── app.dart
│   │       ├── routes.dart         # API base URL and endpoints
│   │       ├── theme.dart
│   │       ├── auth/               # login, register, OTP token views, service, controller
│   │       ├── home/               # home view, subscription and invoice items
│   │       ├── subscriptions/      # create, scan, detail, maintenance views
│   │       ├── payments/           # create, success, failed views
│   │       ├── settings/
│   │       ├── components/         # shared widgets (buttons, QR overlay, device toggle, ...)
│   │       ├── models/             # user, location, subscription, transaction, invoice, device
│   │       └── localization/       # app_en.arb
│   ├── assets/images/
│   ├── android/  ios/  web/  linux/  macos/  windows/
│   ├── test/
│   └── pubspec.yaml
├── officeplus-uml/                 # domain-model.drawio, sequence-diagram.drawio
└── officeplus-trash/               # retired code kept for reference (not part of the build)
    ├── mobile/
    └── web/
```

## Prerequisites

**Backend**
- PHP 8.1+ and Composer
- MySQL 8 (or Docker with the Compose plugin, to use Docker Compose / Laravel Sail)
- Node.js and npm (for Vite and Tailwind)
- A Twilio account (SID, auth token and sender number) for OTP SMS

**Mobile**
- Flutter SDK compatible with Dart `>=3.1.2 <4.0.0`
- Android Studio / Xcode for device builds

## Environment Variables

Copy `officeplus-web/.env.example` to `.env` and set at least:

```env
APP_URL=http://localhost
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=officeplus_web
DB_USERNAME=root
DB_PASSWORD=

# JWT (generate with: php artisan jwt:secret)
JWT_SECRET=
JWT_TTL=1440

# Twilio (used for OTP SMS)
TWILIO_SID=
TWILIO_AUTH_TOKEN=
TWILIO_NUMBER=
```

## Build

### Backend assets

```bash
cd officeplus-web
composer install --no-dev --optimize-autoloader
npm ci
npm run build          # compiles Tailwind CSS and JS with Vite
```

### Backend Docker image (Docker Compose / Laravel Sail)

`officeplus-web/docker-compose.yml` defines two services and builds the app image from Laravel Sail's PHP 8.2 runtime (`./vendor/laravel/sail/runtimes/8.2`). Because that path lives in `vendor/`, install Composer dependencies **before** building the image:

```bash
cd officeplus-web

# Install PHP dependencies without a local PHP install
docker run --rm -u "$(id -u):$(id -g)" -v "$(pwd):/var/www/html" -w /var/www/html \
  laravelsail/php82-composer:latest composer install --ignore-platform-reqs

# Build the image (pick one)
docker compose build            # plain Docker Compose
./vendor/bin/sail build         # Laravel Sail (same compose file)
./vendor/bin/sail build --no-cache   # force a clean rebuild
```

| Service | Image | Ports (host → container) |
|---|---|---|
| `laravel.test` | `sail-8.2/app` (built locally) | `${APP_PORT:-80}` → 80, `${VITE_PORT:-5173}` → same |
| `mysql` | `mysql/mysql-server:8.0` | `${FORWARD_DB_PORT:-3306}` → 3306 |

The project folder is bind-mounted into the container at `/var/www/html`, and MySQL data is kept in the `sail-mysql` volume.

### Mobile

```bash
cd officeplus-mobile
flutter pub get
flutter gen-l10n
flutter build apk --release
```

See [Release](#release) for all mobile targets.

## Deployment

### Backend: local setup (no Docker)

```bash
cd officeplus-web

composer install
npm install

cp .env.example .env
php artisan key:generate
php artisan jwt:secret

php artisan migrate --seed

php artisan serve
npm run dev
```

### Backend: Docker Compose

```bash
cd officeplus-web
cp .env.example .env
```

Edit `.env` for the containers. Compose needs `WWWUSER` and `WWWGROUP`, and the app must reach MySQL by its service name:

```env
WWWUSER=1000          # output of: id -u
WWWGROUP=1000         # output of: id -g
DB_HOST=mysql         # not 127.0.0.1 inside the container
DB_DATABASE=officeplus_web
DB_USERNAME=sail
DB_PASSWORD=choose-a-password
```

Then build and start (see [Build](#backend-docker-image-docker-compose--laravel-sail) for installing `vendor/` first):

```bash
docker compose build
docker compose up -d

# One-time app setup (run commands as the container's "sail" user)
docker compose exec -u sail laravel.test php artisan key:generate
docker compose exec -u sail laravel.test php artisan jwt:secret
docker compose exec -u sail laravel.test php artisan migrate --seed
docker compose exec -u sail laravel.test npm install
docker compose exec -u sail laravel.test npm run build

# Day-to-day
docker compose ps
docker compose logs -f laravel.test
docker compose exec -u sail laravel.test php artisan <command>
docker compose down               # stop (keeps the database volume)
docker compose down -v            # stop and delete the database volume
```

The app is served at `http://localhost:${APP_PORT:-80}`.

### Backend: Laravel Sail

Sail is a thin CLI over the same `docker-compose.yml`, so the setup is identical. Use the same `.env` changes as above, then:

```bash
cd officeplus-web

./vendor/bin/sail up -d
./vendor/bin/sail artisan key:generate
./vendor/bin/sail artisan jwt:secret
./vendor/bin/sail artisan migrate --seed
./vendor/bin/sail npm install
./vendor/bin/sail npm run dev      # or: npm run build

# Day-to-day
./vendor/bin/sail test             # run the test suite
./vendor/bin/sail artisan tinker
./vendor/bin/sail mysql            # MySQL shell
./vendor/bin/sail logs -f
./vendor/bin/sail down
```

Optional: add a shell alias so you can type `sail` instead of `./vendor/bin/sail`:

```bash
alias sail='sh $([ -f sail ] && echo sail || echo vendor/bin/sail)'
```

| Docker Compose | Sail equivalent |
|---|---|
| `docker compose up -d` | `sail up -d` |
| `docker compose down` | `sail down` |
| `docker compose exec -u sail laravel.test php artisan ...` | `sail artisan ...` |
| `docker compose exec -u sail laravel.test composer ...` | `sail composer ...` |
| `docker compose exec -u sail laravel.test npm ...` | `sail npm ...` |
| `docker compose build` | `sail build` |

### Backend: production (without Docker)

```bash
cd officeplus-web

composer install --no-dev --optimize-autoloader
npm ci && npm run build

php artisan migrate --force
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

Notes:
- Set `APP_ENV=production` and `APP_DEBUG=false` in `.env`.
- Point the web server's document root at `officeplus-web/public`.
- `public/avatars` and `public/products` are symlinks to `/var/www/html/storage/app/images/avatars` and `.../products` (the Sail/Compose path). Recreate them if your deployment path differs, for example:
  ```bash
  ln -sfn "$(pwd)/storage/app/images/avatars" public/avatars
  ln -sfn "$(pwd)/storage/app/images/products" public/products
  ```
- The database seeder creates an admin account (`00euclid@officeplus.com` / `password`) plus sample users and locations. **Change or remove this account before deploying to production.**

### Mobile: setup and run

Before running, set the backend address in `officeplus-mobile/lib/src/routes.dart`. When using Docker, this is your host machine's LAN IP plus `APP_PORT` if it isn't 80:

```dart
static const _serverUri = "http://<your-server-host>";
```

Then:

```bash
cd officeplus-mobile

flutter pub get
flutter gen-l10n        # generates localization files from lib/src/localization/*.arb
flutter run
```

## Tests

```bash
# Backend
cd officeplus-web
php artisan test                  # or: sail test / docker compose exec -u sail laravel.test php artisan test

# Mobile
cd officeplus-mobile
flutter analyze
flutter test
```

## Release

### Backend

**Docker image.** The provided Compose file is a development setup: the image contains the PHP runtime only, and the application code is bind-mounted at runtime (`.:/var/www/html`). You can tag and push the built image, but it will not contain the application, so it is not a standalone release artifact:

```bash
docker compose build
docker tag sail-8.2/app registry.example.com/officeplus/web-runtime:1.0.0
docker push registry.example.com/officeplus/web-runtime:1.0.0
```

For a self-contained production image, add a production `Dockerfile` that copies the code in and runs `composer install --no-dev` and `npm run build`. Until then, release the backend with the [production steps](#backend-production-without-docker) above.

### Mobile

```bash
cd officeplus-mobile

# Android
flutter build apk --release
flutter build appbundle --release   # for Google Play

# iOS (requires macOS and Xcode)
flutter build ipa --release

# Web
flutter build web --release
```

Before releasing, bump `version` in `officeplus-mobile/pubspec.yaml` (currently `1.0.0+1`) and point `_serverUri` in `lib/src/routes.dart` at the production API.

## Screenshots

### Mobile Application Screenshots

||||
|---|---|---|
| ![Home](officeplus-screens/Screenshot_20231101_153325.png) | ![New Order](officeplus-screens/Screenshot_20231101_153401.png) | ![Desk Controls](officeplus-screens/Screenshot_20231101_153419.png) |
| ![Sign In](officeplus-screens/Screenshot_20231101_153518.png) | ![Sign Up](officeplus-screens/Screenshot_20231101_153526.png) | ![Subscription](officeplus-screens/Screenshot_20231101_154321.png) |

### Web Application Screenshots


## License

This project is licensed under the [MIT License](LICENSE).