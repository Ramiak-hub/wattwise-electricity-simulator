<<<<<<< HEAD
# WattWise ⚡ — Electricity Bill Estimator

Flutter app (CSCI410 – Mobile Application, Fall 2026-2027) that estimates a
household appliance's energy use and cost. Two pages (inputs, then result), local calculations,
no database, no internet or account needed.

**Energy (kWh)** = (Watts × Hours per day × Days) ÷ 1000
**Cost** = Energy (kWh) × Price per kWh

## Run it (Android Studio)
1. Install the Flutter SDK and the Flutter + Dart plugins in Android Studio.
2. Open this folder, then in the terminal run once: `flutter create --platforms=android .`
   (generates the `android/` folder without touching `lib/`, `pubspec.yaml` or `test/`).
3. `flutter pub get`
4. Pick an emulator or a USB-connected phone and press **Run**.
5. Tests: `flutter test`

## Structure
- `lib/main.dart` – app entry + theme
- `lib/page1.dart` – Page 1: input fields, validation, Reset, arrow button to Page 2
- `lib/page2.dart` – Page 2: result box (kWh and cost) and back arrow
- `lib/appliance.dart` – data model passed between the pages
- `lib/calculator.dart` – formulas and input validation
- `test/calculator_test.dart` – unit tests (normal, empty, invalid, zero/negative)
=======
# wattwise-electricity-estimator
This is an application about an electricity bill simulator that can help the people to enter their usage of electricity on different machines.This will help them find out their electricity bill at the end of the month.
>>>>>>> b1ae9f6d21488dc106e3c3643556b2feee748aca
