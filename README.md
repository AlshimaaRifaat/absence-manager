# Absence Manager

A Flutter application for managing employee absences (sickness and vacations) built with clean architecture principles.

## Demo

Watch the app in action: [Video Demonstration](https://drive.google.com/file/d/1wCFetaPyGi2b23WVVExqmf_LPl6JrEIR/view?usp=sharing)

## Features

- View list of absences with employee names
- Pagination (10 items per page with "Load More" functionality)
- Display total number of absences
- Show absence details:
  - Member name
  - Type of absence (Vacation/Sickness)
  - Period (start and end dates)
  - Member note (when available)
  - Status (Requested/Confirmed/Rejected)
  - Admitter note (when available)
- Filter absences by type (Vacation/Sickness/All)
- Filter absences by date range
- Loading state while fetching data
- Error state with retry functionality
- Empty state when no results found
- **Bonus**: Export absences to iCal format for import into Outlook/Google Calendar

## Architecture

This project follows **Clean Architecture** principles with three main layers:

### Domain Layer
- **Entities**: Core business objects (`Absence`, `Member`, `AbsenceWithMember`)
- **Repositories**: Abstract interfaces for data operations
- **Use Cases**: Business logic operations (`GetAbsences`, `GetTotalAbsencesCount`)

### Data Layer
- **Models**: Data transfer objects extending domain entities
- **Data Sources**: Local JSON file reading (`AbsenceLocalDataSource`)
- **Repository Implementations**: Concrete implementations of domain repositories

### Presentation Layer
- **BLoC**: State management using `flutter_bloc`
- **Pages**: UI screens (`AbsenceListPage`)
- **Widgets**: Reusable UI components

## Tech Stack

- **Flutter**: UI framework
- **BLoC**: State management
- **GetIt**: Dependency injection
- **Dartz**: Functional programming with `Either` for error handling
- **Equatable**: Value equality
- **Cached Network Image**: Image caching
- **URL Launcher**: iCal file handling
- **Share Plus**: File sharing on mobile platforms
- **Path Provider**: File system access for saving iCal files

## Getting Started

### Prerequisites

- Flutter SDK (>=3.2.0)
- Dart SDK (>=3.2.0)
- Android Studio / VS Code with Flutter extensions

### Installation

1. Clone the repository:
```bash
git clone https://github.com/AlshimaaRifaat/absence-manager.git
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

### Running Tests

```bash
flutter test
```

## Usage

### Viewing Absences
- The app displays absences in a list format
- Each absence shows member name, type, dates, notes, and status
- Scroll to see more absences or click "Load More" for pagination

### Filtering
- **By Type**: Use the dropdown in the filter bar to filter by Vacation, Sickness, or All
- **By Date**: Click the date button to select a date range
- **Clear Filters**: Click the clear icon to reset all filters

### Exporting to iCal
- Click the calendar icon in the app bar
- The app will generate an `.ics` file
- On mobile (Android/iOS): The system share sheet will open automatically, allowing you to:
  - Share via email (Gmail, Outlook, etc.)
  - Save to Google Drive, Dropbox, or other cloud storage
  - Open directly in calendar apps (Google Calendar, etc.)
  - Share via any app that supports file sharing
- On web/desktop: File is downloaded automatically
- Import the `.ics` file into Outlook, Google Calendar, or any calendar app that supports iCal format

## Design Principles

- **SOLID Principles**: Single Responsibility, Open/Closed, Liskov Substitution, Interface Segregation, Dependency Inversion
- **Clean Architecture**: Separation of concerns with clear layer boundaries
- **Dependency Injection**: Loose coupling using GetIt
- **Error Handling**: Functional approach with `Either<Failure, Success>`
- **State Management**: Reactive state management with BLoC pattern
- **Testing**: Unit tests for use cases and models

## Code Quality

- Linter configured with `flutter_lints`
- Consistent code formatting
- Meaningful variable and function names
- Comprehensive error handling
- Proper null safety

## Future Enhancements

- Network API integration
- Caching with local database
- Search functionality
- Sort options
- Absence creation/editing
- Push notifications
- Dark mode support
