# Trivia Quiz App

A Flutter mobile application that fetches trivia questions from the Open Trivia Database API and provides an interactive quiz experience.

## Features

- **API Integration**: Fetches 10 multiple-choice trivia questions from the Open Trivia Database API
- **Category**: General Knowledge (Category 9)
- **Difficulty**: Easy level questions
- **Interactive UI**:
  - Progress indicator showing quiz completion
  - Real-time score tracking
  - Color-coded feedback (green for correct, red for incorrect)
  - Visual feedback with icons
  - Smooth navigation between questions
- **Results Screen**: Displays final score with percentage and option to replay
- **Error Handling**: Graceful error handling with retry option
- **HTML Entity Decoding**: Properly decodes special characters in questions and answers

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── models/
│   └── question.dart           # Question data model
├── screens/
│   └── quiz_screen.dart        # Main quiz UI and logic
└── services/
    └── api_service.dart        # API integration service
```

## Dependencies

- **flutter**: Flutter SDK
- **http** (^1.1.0): For making HTTP requests to the API
- **html_unescape** (^2.0.0): For decoding HTML entities in API responses
- **cupertino_icons** (^1.0.8): iOS-style icons

## Open Trivia Database API

### API Endpoint
```
https://opentdb.com/api.php?amount=10&category=9&difficulty=easy&type=multiple
```

### Parameters Used
- `amount=10`: Number of questions to retrieve
- `category=9`: General Knowledge category
- `difficulty=easy`: Easy difficulty level
- `type=multiple`: Multiple-choice questions

### API Response Format
```json
{
  "response_code": 0,
  "results": [
    {
      "question": "What is the capital of France?",
      "correct_answer": "Paris",
      "incorrect_answers": ["Berlin", "London", "Rome"]
    }
  ]
}
```

## How It Works

1. **Initialization**: When the app starts, it fetches 10 trivia questions from the API
2. **Question Display**: Questions are displayed one at a time with four answer options
3. **Answer Selection**: User taps an answer, which becomes disabled after selection
4. **Feedback**: Immediate visual feedback shows if the answer was correct or incorrect
5. **Navigation**: User proceeds to the next question
6. **Results**: After all questions, a summary screen shows the final score
7. **Replay**: User can restart the quiz to get new questions

## Setup and Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd inclass18
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## Building for Android

### Build APK
```bash
flutter build apk --release
```

The APK will be generated at: `build/app/outputs/flutter-apk/app-release.apk`

### Build App Bundle (for Google Play)
```bash
flutter build appbundle --release
```

## Building for iOS

```bash
flutter build ios --release
```

## Key Components

### Question Model ([lib/models/question.dart](lib/models/question.dart))
- Parses JSON data from API
- Combines correct and incorrect answers into shuffled options
- Decodes HTML entities for proper text display

### API Service ([lib/services/api_service.dart](lib/services/api_service.dart))
- Handles HTTP GET request to Open Trivia Database
- Validates API response
- Returns list of Question objects
- Includes error handling

### Quiz Screen ([lib/screens/quiz_screen.dart](lib/screens/quiz_screen.dart))
- Main UI component
- State management for quiz progress
- Score tracking
- Answer validation
- Visual feedback system
- Results display

## Screenshots

The app includes:
- Loading screen with circular progress indicator
- Question display with 4 answer buttons
- Green/red color feedback for correct/incorrect answers
- Progress bar showing quiz completion
- Score counter in the app bar
- Results screen with trophy icon and percentage score
- Retry/Play Again functionality

## Learning Objectives

This project demonstrates:
- Making HTTP API requests in Flutter
- Parsing JSON data
- State management with StatefulWidget
- Building responsive UI layouts
- Handling user interactions
- Error handling and loading states
- Navigation flow
- Material Design components
- HTML entity decoding

## Future Enhancements

Potential improvements:
- Add category selection
- Add difficulty level selection
- Implement timer for each question
- Add sound effects
- Store high scores locally
- Add animations and transitions
- Support for true/false questions
- Leaderboard functionality

## License

This project is created for educational purposes.

## API Attribution

Questions provided by [Open Trivia Database](https://opentdb.com/) - Free to use, user-contributed trivia question database.
