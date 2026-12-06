# BMI Calculator App — Flutter

<p align="center"><strong>A Flutter learning project for calculating and presenting Body Mass Index.</strong></p>

## Table of Contents
- [Overview](#overview)
- [What Is BMI?](#what-is-bmi)
- [Application Scope](#application-scope)
- [Technology Stack](#technology-stack)
- [Project Structure](#project-structure)
- [Requirements](#requirements)
- [Getting Started](#getting-started)
- [Run the App](#run-the-app)
- [Development Checks](#development-checks)
- [Health and Safety Notes](#health-and-safety-notes)
- [Limitations](#limitations)
- [Potential Improvements](#potential-improvements)
- [License](#license)

## Overview
**BMI Calculator App** is a Flutter application project centered on a Body Mass Index calculator interface. The repository currently keeps its main application entry point in `lib/main.dart` and declares Syncfusion Flutter Gauges for gauge-style visual presentation.

The purpose of the project is to practice Flutter UI development and the presentation of a calculated numeric result. Review the calculation and category ranges in the source before relying on the displayed result.

## What Is BMI?
Body Mass Index (BMI) is calculated as:

`BMI = weight (kg) / height (m)²`

For example, if a person weighs 70 kg and is 1.75 m tall:

`BMI = 70 / (1.75 × 1.75) ≈ 22.86`

BMI is a population-level screening measure. It does not directly measure body fat, diagnose a condition, or account for every factor that affects an individual's health.

## Application Scope
The repository contains a Flutter app entry point and a gauge dependency. The exact input controls, validation rules, calculation flow, and category labels should be checked in `lib/main.dart`.

Do not assume that the app supports medical assessment, user profiles, history, or cloud storage unless those capabilities are implemented in the source.

## Technology Stack
| Technology | Purpose |
|---|---|
| Flutter | Cross-platform application UI |
| Dart | Programming language |
| Material UI | Flutter interface components |
| Syncfusion Flutter Gauges | Gauge-style visualization dependency |

## Project Structure
```text
BMI_CALCULATOR_APP/
├── lib/
│   └── main.dart       # Application entry point and primary UI
├── pubspec.yaml        # Dependencies and package configuration
└── README.md
```

## Requirements
- Flutter SDK compatible with the project's SDK constraints.
- Dart SDK bundled with Flutter.
- Android Studio or VS Code with Flutter and Dart extensions.
- Android emulator or supported physical device.

Verify your setup:
```bash
flutter doctor
```

## Getting Started
```bash
git clone https://github.com/nurul-00/BMI_CALCULATOR_APP.git
cd BMI_CALCULATOR_APP
flutter pub get
```

## Run the App
```bash
flutter run
```

List connected devices:
```bash
flutter devices
```

## Development Checks
Run static analysis:
```bash
flutter analyze
```

Run tests:
```bash
flutter test
```

Before extending the app, test the calculation using known values and verify that invalid height or weight input is handled safely.

## Health and Safety Notes
BMI should not be used as a standalone diagnosis or as a substitute for professional medical advice. Interpretation may differ for children, adolescents, pregnant people, athletes, older adults, and other populations. If this app is used as a learning demo, make that limitation visible to users.

## Limitations
- The main source is currently concentrated in `lib/main.dart`.
- Input validation and supported BMI categories must be verified from the source.
- No user account, profile history, or cloud synchronization is documented as implemented.
- The gauge dependency alone does not establish the exact visual behavior or clinical validity of the displayed ranges.

## Potential Improvements
1. Separate calculation logic from UI widgets.
2. Add unit tests for the BMI formula and boundary values.
3. Validate height and weight input, including zero and negative values.
4. Add clear units (kg, cm, or m) and convert consistently.
5. Explain the limitations of BMI in the result screen.
6. Improve accessibility labels and responsive layout.
7. Add optional local history only with clear privacy controls.

## License
No explicit open-source license is currently specified. Unless a license is added, the source remains subject to the repository owner's rights. Contact the owner before reuse or redistribution.
