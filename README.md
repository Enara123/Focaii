# Focaii

[![Tests](https://github.com/Enara123/Focaii/actions/workflows/test.yml/badge.svg)](https://github.com/Enara123/Focaii/actions/workflows/test.yml)

An all-in-one productivity app for students, built with Swift and SwiftUI. Focaii helps you set goals, break them into tasks, track focused work time, and see how far you've come.

<!-- Screenshots: add PNGs to docs/screenshots/ and uncomment.
<p align="center">
  <img src="docs/screenshots/dashboard.png" width="200" alt="Dashboard">
  <img src="docs/screenshots/goalcraft.png" width="200" alt="GoalCraft">
  <img src="docs/screenshots/focus-time.png" width="200" alt="Focus Time">
  <img src="docs/screenshots/progress-hub.png" width="200" alt="Progress Hub">
</p>
-->

## Features

- **GoalCraft:** set SMART goals with a deadline and milestones, then break them into tasks.
- **Focus Time:** track time against a task with a Pomodoro or custom timer. The timer shows on the Lock Screen and Dynamic Island through a Live Activity.
- **Deep Focus:** a distraction-free timer with built-in lo-fi music.
- **Progress Hub:** completion percentage, tasks completed, time tracked, and days left for each goal.
- **Accounts:** sign up and log in with a username, backed by Firebase Authentication and Firestore.
- Light and dark mode, and VoiceOver labels on the main controls.

## My role

I designed and built Focaii on my own, from the UI design in SwiftUI to the data layer, Firebase integration, Live Activity widget, and tests.

## Tech stack

| Area | Technology |
|---|---|
| UI | SwiftUI |
| Local storage | Core Data |
| Auth and cloud data | Firebase Authentication, Cloud Firestore |
| System integration | ActivityKit (Live Activities), WidgetKit, UserNotifications, AVFoundation |
| Tests | Swift Testing, run on GitHub Actions |

## Project structure

```
Focaii/
  Models/          Auth, goal and progress models
  Utils/           Input validation and login rules
  Views/           Dashboard, GoalCraft, FocusTime, DeepFocus, ProgressHub
FocusTimer/        Widget extension with the Focus Time Live Activity
FocaiiTests/       Unit tests
```

## Running locally

Requirements: Xcode 16 or later and an iOS 18.2 simulator or device.

1. Clone the repo and open `Focaii.xcodeproj`. Xcode fetches the Firebase Swift package on first open.
2. Create a Firebase project with Authentication (Email/Password) and Cloud Firestore turned on, and add an iOS app to it.
3. Download that app's `GoogleService-Info.plist` and put it in the repo root, next to `Focaii.xcodeproj`. It is gitignored, so your keys stay private.
4. Select the **Focaii** scheme and run.

## Tests

Unit tests cover the login rules and input validation (usernames, emails, password strength). They don't call Firebase, so they run offline.

Run them in Xcode with **Product > Test**, or from the command line:

```bash
xcodebuild test -project Focaii.xcodeproj -scheme Focaii \
  -destination 'platform=iOS Simulator,name=iPhone 16' \
  -only-testing:FocaiiTests
```

## Author

**Enara Koperahewa** · [Portfolio](https://enarakop.dev)
