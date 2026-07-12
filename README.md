# 📱 README.md for Flutter MVVM App

Here's a comprehensive README.md file for your project:

```markdown
# Flutter MVVM Architecture App

A modern Flutter application built using **MVVM Architecture** with **BLoC** state management and **Dio** for network calls.

![Flutter](https://img.shields.io/badge/Flutter-3.x-blue?style=for-the-badge&logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.x-blue?style=for-the-badge&logo=dart)
![BLoC](https://img.shields.io/badge/BLoC-8.x-orange?style=for-the-badge)
![Dio](https://img.shields.io/badge/Dio-5.x-green?style=for-the-badge)

---

## 📋 Table of Contents

- [Features](#-features)
- [Architecture](#-architecture)
- [Project Structure](#-project-structure)
- [Dependencies](#-dependencies)
- [Getting Started](#-getting-started)
- [Running Tests](#-running-tests)
- [Screenshots](#-screenshots)
- [API Integration](#-api-integration)
- [Contributing](#-contributing)

---

## ✨ Features

### Login Feature
- 📧 Email and Password authentication
- 🔒 Password visibility toggle
- ✅ Form validation
- 🎨 Beautiful gradient UI
- 🔔 Error handling with snackbar notifications
- 🔄 Navigate to Home on successful login
- 🌐 Social login buttons (Google, Facebook, Apple)

### Home Feature
- 📱 List view with images and text
- 🏷️ Category badges
- ⭐ Rating display
- 🔄 Pull to refresh
- ➕ Add new item functionality
- 📶 Offline support with mock data
- 🎨 Beautiful card-based UI

---

## 🏛️ Architecture

This app follows **MVVM (Model-View-ViewModel)** architecture pattern:

```
┌─────────────────┐
│     View        │  ←→  Widgets, Pages, UI Components
│   (Flutter)     │
└────────┬────────┘
│ observes
↓
┌─────────────────┐
│   ViewModel     │  ←→  BLoC (Business Logic Component)
│     (BLoC)      │
└────────┬────────┘
│ calls
↓
┌─────────────────┐
│    Repository   │  ←→  Data coordination
└────────┬────────┘
│ uses
↓
┌─────────────────┐
│   Dio Client    │  ←→  HTTP API calls
│     (Model)     │
└─────────────────┘
```

### Key Components

| Layer | Responsibility | Files |
|-------|---------------|-------|
| **View** | UI Components, Widgets | `login_page.dart`, `home_page.dart` |
| **ViewModel** | State Management, Business Logic | `login_bloc.dart`, `home_bloc.dart` |
| **Repository** | Data Source Coordination | `auth_repository.dart`, `home_repository.dart` |
| **Model** | Data Classes | `login_model.dart`, `home_item_model.dart` |

---

## 📁 Project Structure

```
lib/
├── core/
│   ├── network/
│   │   ├── api_client.dart          # Dio client configuration
│   │   └── api_end_points.dart      # API endpoint constants
│   ├── theme/
│   │   └── app_theme.dart           # App theme and colors
│   └── utils/
│       └── asset_loader.dart        # JSON asset loader
│
├── features/
│   ├── login/
│   │   ├── models/
│   │   │   └── login_model.dart     # Login data models
│   │   ├── view/
│   │   │   └── login_page.dart      # Login UI
│   │   └── viewmodel/
│   │       ├── login_bloc.dart      # Login BLoC
│   │       ├── login_event.dart     # Login events
│   │       └── login_state.dart     # Login states
│   │
│   └── home/
│       ├── models/
│       │   └── home_item_model.dart # Home item model
│       ├── view/
│       │   └── home_page.dart       # Home UI
│       └── viewmodel/
│           ├── home_bloc.dart       # Home BLoC
│           ├── home_event.dart      # Home events
│           └── home_state.dart      # Home states
│
├── repositories/
│   ├── auth_repository.dart         # Authentication repository
│   └── home_repository.dart         # Home data repository
│
├── locator.dart                     # Dependency injection setup
└── main.dart                        # App entry point

assets/
└── mock/
└── home_data.json              # Mock data for testing

test/
└── features/
└── login/
└── models/
└── login_model_test.dart
```

---

## 📦 Dependencies

### Core Dependencies
```yaml
dependencies:
  flutter_bloc: ^8.1.3      # BLoC state management
  bloc: ^8.1.2              # BLoC library
  dio: ^5.4.0               # HTTP client
  get_it: ^7.6.4            # Dependency injection
  equatable: ^2.0.5         # Value equality
```

### Dev Dependencies
```yaml
dev_dependencies:
  flutter_test:             # Flutter testing
  bloc_test: ^9.1.5         # BLoC testing
  mockito: ^5.4.3           # Mocking library
  build_runner: ^2.4.7      # Code generation
```

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.x or higher)
- Dart SDK (3.x or higher)
- Android Studio / VS Code
- iOS (Mac only) / Android device or emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd testflutter
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Configuration

#### API Configuration

Update API endpoints in `lib/core/network/api_end_points.dart`:

```dart
class ApiEndpoints {
  static const String baseUrl = 'https://api.example.com';
  static const String login = '/api/login';
  static const String logout = '/api/logout';
}
```

#### Mock Data

Mock data is stored in `assets/mock/home_data.json`. Update this file for testing with different data sets.

---

## 🧪 Running Tests

### Run All Tests
```bash
flutter test
```

### Run Specific Test
```bash
flutter test test/features/login/models/login_model_test.dart
```

### Run with Coverage
```bash
flutter test --coverage
```

### Generate Mock Files
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 📸 Screenshots

### Login Page
- Gradient background with decorative elements
- Email and Password fields with icons
- Password visibility toggle
- Social login buttons
- Sign up link

### Home Page
- List of items with images
- Category badges
- Rating display
- Pull to refresh
- Add item FAB

---

## 🔌 API Integration

### Authentication API

**Login Endpoint:**
```
POST /api/login
Body: {
  "email": "user@example.com",
  "password": "password123"
}

Response: {
  "user": {
    "id": "1",
    "name": "John Doe",
    "email": "user@example.com"
  }
}
```

### Home Data API

**Get Items Endpoint:**
```
GET /api/home/items

Response: {
  "status": "success",
  "data": [
    {
      "id": 1,
      "title": "Item Title",
      "description": "Item description",
      "image_url": "https://...",
      "category": "Category",
      "rating": 4.5
    }
  ]
}
```

---

## 🎨 Theme

The app uses a custom theme defined in `lib/core/theme/app_theme.dart`:

### Color Palette

| Color | Hex Code | Usage |
|-------|----------|-------|
| Primary | `#6C63FF` | Buttons, accents, gradients |
| Secondary | `#FFFF6584` | Highlights, badges |
| Background | `#F5F7FA` | Screen background |
| Text Primary | `#1A1A2E` | Headings, titles |
| Text Secondary | `#6B7280` | Body text |
| Error | `#EF4444` | Error messages |

---

## 📱 Supported Platforms

- ✅ Android (API 21+)
- ✅ iOS (iOS 12+)
- 🔄 Web (Chrome, Safari, Firefox)
- 🔄 Windows
- 🔄 macOS
- 🔄 Linux

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/new-feature`)
3. Commit your changes (`git commit -m 'Add new feature'`)
4. Push to the branch (`git push origin feature/new-feature`)
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License.

---

## 👨‍💻 Author

**Your Name**
- GitHub: [@yourusername](https://github.com/yourusername)
- Email: your.email@example.com

---

## 🙏 Acknowledgments

- [Flutter](https://flutter.dev)
- [BLoC Library](https://bloclibrary.dev)
- [Dio](https://pub.dev/packages/dio)
- [GetIt](https://pub.dev/packages/get_it)

---

## 📞 Support

For support, email your.email@example.com or open an issue in the repository.

---

**Made with ❤️ using Flutter**
```

---

## 📝 How to Use

1. Copy the above content
2. Paste it into your `README.md` file
3. Update the following placeholders:
   - `<repository-url>` - Your actual repo URL
   - `your.email@example.com` - Your email
   - `@yourusername` - Your GitHub username
   - Add actual screenshots if available

---

यह README.md आपकے project की सभी details को professionally present करेगा!# Flutter-MVVM-Sample
