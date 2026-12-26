# BırakGez E2E Tests

End-to-end tests for [BırakGez](https://github.com/yenicibaha/birakgez), my luggage storage app, written with [Maestro](https://maestro.dev). They run against a local server with demo shops. The flows are new and have not had a full passing run yet.

## What is covered

| Flow | Checks | Tags |
|---|---|---|
| `01-home` | Demo shops load, a shop can be picked | smoke |
| `02-language` | English and Turkish switch both ways | smoke |
| `03-total` | The total follows the number of bags | booking |
| `04-required-fields` | No booking without consent | booking, negative |
| `05-booking` | A booking is made and kept on the device | booking, smoke |
| `06-cancel` | A booking can be cancelled | booking |
| `07-login-wrong-password` | The shop login refuses a wrong password | shop, negative |
| `08-customer-to-shop` | A customer's booking appears in the shop's panel | e2e |

## How it is built

- `flows/`: one file per scenario. Each starts from a clean install, so they run alone and in any order.
- `subflows/`: shared steps such as starting the app, filling in the form, booking and logging in. A changed screen is fixed in one place.
- `.github/workflows/e2e.yml`: started by hand; builds the app from source, runs the flows on an Android emulator and keeps the report.

The tests use their own local server, never the public demo.

## Run it

You need Node 24, Flutter, [Maestro](https://docs.maestro.dev) and a running Android emulator. In a copy of the BırakGez repository, first replace `#0F1113` with `@color/icon_background` in both `launch_background.xml` files under `mobile/android/app/src/main/res`, because the raw colour breaks the Android build. Then:

```bash
cd web && DEMO=1 DEMO_PASSWORD=local-demo-pass node server.js
```

```bash
cd mobile && flutter build apk --debug --dart-define=API_URL=http://localhost:4041
```

```bash
adb reverse tcp:4041 tcp:4041 && adb install -r build/app/outputs/flutter-apk/app-debug.apk
```

Then, in this repository:

```bash
maestro test -e SHOP_PASSWORD=local-demo-pass .
```

Only the quick ones:

```bash
maestro test --include-tags smoke -e SHOP_PASSWORD=local-demo-pass .
```

Made by [Baha Yenici](https://github.com/yenicibaha).
