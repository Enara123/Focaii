# Focaii

[![Swift](https://img.shields.io/badge/Swift-5-F05138?logo=swift&logoColor=white)](https://swift.org)
[![SwiftUI](https://img.shields.io/badge/SwiftUI-0D96F6?logo=swift&logoColor=white)](https://developer.apple.com/xcode/swiftui/)
[![iOS](https://img.shields.io/badge/iOS-18.2%2B-000000?logo=apple&logoColor=white)](https://developer.apple.com/ios/)
[![Firebase](https://img.shields.io/badge/Firebase-Auth%20%7C%20Firestore-FFCA28?logo=firebase&logoColor=black)](https://firebase.google.com)
[![Core Data](https://img.shields.io/badge/Core%20Data-1575F9?logo=apple&logoColor=white)](https://developer.apple.com/documentation/coredata)
[![WidgetKit](https://img.shields.io/badge/Live%20Activities-WidgetKit-34C759?logo=apple&logoColor=white)](https://developer.apple.com/documentation/activitykit)

An all-in-one productivity app for students, built with Swift and SwiftUI. Focaii helps you set goals, break them into tasks, track focused work time, and see how far you've come.

<p align="center">
  <img src="docs/screenshots/home.png" width="180" alt="Home">
  <img src="docs/screenshots/set-a-goal.png" width="180" alt="GoalCraft: set a goal">
  <img src="docs/screenshots/deep-focus.png" width="180" alt="Deep Focus timer with lo-fi music">
  <img src="docs/screenshots/focus-time.png" width="180" alt="Focus Time timer">
  <img src="docs/screenshots/progress-hub.png" width="180" alt="Progress Hub">
</p>

## Features

- **GoalCraft:** set SMART goals with a deadline and milestones, then break them into tasks.
- **Focus Time:** track time against a task with a Pomodoro or custom timer. The timer shows on the Lock Screen and Dynamic Island through a Live Activity.
- **Deep Focus:** a distraction-free timer with built-in lo-fi music.
- **Progress Hub:** completion percentage, tasks completed, time tracked, and days left for each goal.
- **Accounts:** sign up and log in with a username, backed by Firebase Authentication and Firestore.
- Light and dark mode, and VoiceOver labels on the main controls.

## My role

I designed and built Focaii on my own, from the UI design in SwiftUI to the data layer, Firebase integration and Live Activity widget.

## Tech stack

| Area | Technology |
|---|---|
| UI | SwiftUI |
| Local storage | Core Data |
| Auth and cloud data | Firebase Authentication, Cloud Firestore |
| System integration | ActivityKit (Live Activities), WidgetKit, UserNotifications, AVFoundation |

## Project structure

```
Focaii/
  Models/          Auth, goal and progress models
  Utils/           Input validation and the current user
  Views/           Dashboard, GoalCraft, FocusTime, DeepFocus, ProgressHub
FocusTimer/        Widget extension with the Focus Time Live Activity
```

## Running locally

Requirements: Xcode 16 or later and an iOS 18.2 simulator or device.

1. Clone the repo and open `Focaii.xcodeproj`. Xcode fetches the Firebase Swift package on first open.
2. Create a Firebase project with Authentication (Email/Password) and Cloud Firestore turned on, and add an iOS app to it.
3. Download that app's `GoogleService-Info.plist` and put it in the repo root, next to `Focaii.xcodeproj`. It is gitignored, so your keys stay private.
4. Select the **Focaii** scheme and run.

## Author

**Enara Koperahewa** · [Portfolio](https://enarakop.dev)
