# Student Grade Tracker

A Flutter app for tracking student subjects, marks, grades, and result summary.

## Features

- Add subjects with validated name and mark fields.
- View all subjects in a `ListView.builder`.
- Swipe a subject to delete it with `Dismissible`.
- See live summary data for total subjects, passing subjects, average mark, and overall grade.
- Switch between custom light and dark themes from the AppBar.
- Manage all app state with Provider.

## Grade Rules

- `A`: 80 or above
- `B`: 65 to 79
- `C`: 50 to 64
- `F`: below 50

## How to Run

Install Flutter, then run:

```bash
flutter pub get
flutter run
```

## How to Test

```bash
flutter analyze
flutter test
```
