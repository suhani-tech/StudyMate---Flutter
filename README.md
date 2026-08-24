# StudyMate – Flutter Mobile Application

StudyMate is a student-focused mobile application prototype developed using Flutter and Dart. The application is designed to help students organize their studies through features such as study planning, notes, to-do management, a Pomodoro timer, progress tracking, and profile/settings.

## Week 4 – API Integration and Asynchronous Data Handling

As part of Week 4, the StudyMate application was extended with a public REST API integration. The purpose of this update is to demonstrate asynchronous data retrieval, JSON processing, error handling, and dynamic presentation of external data within the mobile application.

For the Week 4 implementation, the ZenQuotes public API is used to retrieve motivational quotes for the Daily Motivation section of the Home Dashboard.

The application does not use a custom backend, Firebase, or a database. Most application data remains static or in-memory, while the Daily Motivation feature retrieves data dynamically from the public API.

## Features

### Main Application Features

- Splash Screen
- Onboarding
- Login
- Sign Up
- Home Dashboard
- Study Planner / Calendar
- Notes
- To-Do List
- Pomodoro Timer
- Progress Tracking
- Profile and Settings

### Week 4 API Features

- Public REST API integration
- Dynamic motivational quotes
- Asynchronous API requests using `async` and `await`
- JSON response parsing
- Separate API service
- Separate quote data model
- Loading state while fetching data
- Successful API response display
- Network and API error handling
- Offline fallback quote
- Refresh functionality
- User-friendly error and offline messages
- Comments explaining API-related implementation

## Technology Stack

- Framework: Flutter
- Programming Language: Dart
- UI Framework: Material Design 3
- Font: Poppins
- HTTP Client: `http`
- API: ZenQuotes Public REST API
- Backend: None
- Database: None
- Authentication: None
- Data Storage: Static/In-memory data

## API Integration

### API Used

ZenQuotes Public API

### API Endpoint

https://zenquotes.io/api/random

The endpoint returns a random motivational quote in JSON format.

### Example API Response

```json
[
  {
    "q": "Quote text",
    "a": "Author"
  }
]
```

## API Integration Flow

The API integration follows this flow:

```text
Home Dashboard
      ↓
Quote Widget
      ↓
Quote Service
      ↓
HTTP GET Request
      ↓
ZenQuotes API
      ↓
JSON Response
      ↓
Quote Model
      ↓
UI Display
```

The API-related implementation is separated into different files to keep the code organized and maintainable.

## Asynchronous Data Handling

The application uses Dart's `Future`, `async`, and `await` features to retrieve API data asynchronously.

The process works as follows:

1. The Home Dashboard loads the Daily Motivation widget.
2. The widget requests a motivational quote from the Quote Service.
3. The Quote Service sends an HTTP GET request to the ZenQuotes API.
4. The application waits asynchronously for the API response.
5. The JSON response is decoded and processed.
6. The received data is converted into a `QuoteModel`.
7. The UI is updated with the retrieved quote.
8. If the request fails, an appropriate error or fallback state is displayed.

Asynchronous handling prevents the application interface from being blocked while waiting for the network response.

## Error Handling

The application includes error handling for different types of API and network failures.

The following situations are handled:

* No internet connection
* Request timeout
* HTTP 429 rate-limit response
* Other HTTP errors
* Invalid or malformed JSON
* Unexpected API responses
* Unexpected runtime errors

Instead of allowing the application to crash, errors are caught and handled appropriately.

A locally stored fallback quote is also provided. If the API is unavailable, the application can still display motivational content to the user.

## User-Friendly Presentation

The API data is displayed inside a Daily Motivation card on the Home Dashboard.

The interface provides different states depending on the API request:

* Loading state while the request is in progress
* Quote and author when the request succeeds
* Error/offline state when the request fails
* Local fallback quote when the API is unavailable
* Refresh option to request another quote

This makes the API feature easy to understand and use.

## Project Structure

```text
lib/
├── main.dart
│
├── models/
│   └── quote_model.dart
│
├── services/
│   └── quote_service.dart
│
├── screens/
│   ├── splash_screen.dart
│   ├── onboarding_screen.dart
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   ├── home_screen.dart
│   ├── notes_screen.dart
│   ├── calendar_screen.dart
│   ├── todo_screen.dart
│   ├── pomodoro_screen.dart
│   ├── progress_screen.dart
│   └── profile_screen.dart
│
├── widgets/
│   └── quote_card.dart
│
├── theme/
│   └── app_theme.dart
│
└── utils/
    └── app_data.dart
```

### Important API Files

#### `models/quote_model.dart`

This file defines the model used to represent quote information received from the API.

#### `services/quote_service.dart`

This file is responsible for:

* Sending the HTTP request
* Processing the API response
* Decoding JSON data
* Creating the quote model
* Handling API and network errors

#### `widgets/quote_card.dart`

This widget displays the motivational quote and manages loading, success, error, and fallback states.

#### `screens/home_screen.dart`

The Home Dashboard integrates the Daily Motivation feature and displays the API-generated content to the user.

## Dependencies

The main dependencies used in the project include:

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.5.0
  google_fonts: ^6.2.1
```

To install the project dependencies, run:

```bash
flutter pub get
```

## How to Run the Project

### Requirements

* Flutter SDK
* Dart SDK
* Android Studio or Android SDK for Android testing
* VS Code or Android Studio
* Internet connection for live API data

### Steps

1. Extract the submitted ZIP file.
2. Open the Flutter project folder in VS Code or Android Studio.
3. Make sure the terminal is opened in the project root containing `pubspec.yaml`.
4. Run:

```bash
flutter pub get
```

5. Check the available devices:

```bash
flutter devices
```

6. Run the application:

```bash
flutter run
```

For testing the live API functionality, the device or emulator should have an active internet connection.

## API Feature Testing

To test the Week 4 API integration:

1. Launch the StudyMate application.
2. Navigate to the Home Dashboard.
3. Locate the Daily Motivation section.
4. Wait for the API request to complete.
5. Verify that the quote and author are displayed.
6. Use the refresh option to request another quote.
7. If the network is unavailable, verify that the application shows the offline or fallback state instead of crashing.

## Code Documentation

Comments have been added to the API-related code to explain:

* How the HTTP request is performed
* How asynchronous operations are handled
* How the API response is processed
* How JSON data is converted into a model
* How different errors are handled
* How loading and failure states are managed

## Limitations

* The application depends on the availability of the ZenQuotes public API.
* An internet connection is required to retrieve fresh quotes.
* Public APIs may have request or rate limits.
* The application does not use a custom backend.
* The application does not use Firebase or a persistent database.
* Most application data remains static or in-memory.
* The API response format is assumed to remain compatible with the implemented parser.
* No automated integration test has been implemented for the live API.

## Week 4 Deliverables

The Week 4 submission contains:

* Updated Flutter source code
* Public REST API integration
* Asynchronous data handling
* JSON response processing
* API error handling
* Offline fallback functionality
* User-friendly API data presentation
* Comments in API-related code
* README documentation
* Week 4 API Integration Documentation (Word .docx)

## Submission Checklist

* [x] Flutter source code included
* [x] Public REST API integrated
* [x] Asynchronous API calls implemented
* [x] JSON response processed
* [x] API data displayed in the UI
* [x] Loading state implemented
* [x] Error handling implemented
* [x] Offline fallback implemented
* [x] Refresh functionality implemented
* [x] API-related code comments included
* [x] API endpoint documented
* [x] Integration process documented
* [x] Error handling documented
* [x] Limitations documented
* [x] Week 4 documentation (.docx) included

## Conclusion

The Week 4 update extends StudyMate from a primarily static Flutter prototype into an application capable of retrieving and displaying dynamic external data.

The ZenQuotes API integration demonstrates practical implementation of REST API communication, asynchronous programming, JSON processing, error handling, loading states, and offline fallback mechanisms in Flutter.

The implementation is organized using separate models, services, widgets, and screens to maintain clean and manageable code.
