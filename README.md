# TAU-CSC 307 Holiday Practical Assignment

**Name:** Akinyele Ritchie A.  
**Matric No:** 24/10MSS072  
**Department:** Software Engineering (300 Level)  
**Flutter version:** 3.50.1 (stable)

As a Software Engineering student, I built two of the four apps.

## App 1: Student Digital ID & Profile Card
- Glass-style profile card with light and dark mode
- Contacts that copy when tapped
- Skills, interests and expandable academic info

| Light | Dark |
|---|---|
| ![Light](app1_profile_card/screenshots/light.png) | ![Dark](app1_profile_card/screenshots/dark.png) |

## App 2: Smart Unit & CGPA Calculator
- Converts temperature, length and weight
- Calculates GPA on a 5-point scale
- Adds and removes courses, with input validation
- Unit tests for the calculations

| Converter | CGPA |
|---|---|
| ![Converter](app2_unit_converter/screenshots/converter.png) | ![CGPA](app2_unit_converter/screenshots/cgpa.png) |

## Project Structure
- `app1_profile_card/lib/`: `main.dart` and `screens/`
- `app2_unit_converter/lib/`: `main.dart`, `calc.dart` and `screens/`

## How to Run
```bash
cd app1_profile_card   # or app2_unit_converter
flutter pub get
flutter run -d edge
```

To run the tests, use `flutter test` inside `app2_unit_converter`.
