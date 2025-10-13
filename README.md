# 🍔 Restaurant App 📱

A Flutter application for browsing, searching, and reviewing restaurants. This app allows users to discover new dining options, view detailed restaurant information, and share their experiences with others. It leverages a remote API for restaurant data, a local SQLite database for persistent storage, and local notifications for timely updates.

## 🚀 Key Features

- **Browse Restaurants:** Explore a curated list of restaurants with essential details.
- **Search Functionality:** Quickly find restaurants based on keywords.
- **Detailed Restaurant Views:** Access comprehensive information about each restaurant, including menus, reviews, and ratings.
- **User Reviews:** Submit and view customer reviews for restaurants.
- **Favorite Restaurants:** Save your favorite restaurants for easy access.
- **Local Data Storage:** Persist favorite restaurants locally using SQLite.
- **Local Notifications:** Receive timely updates and reminders via local notifications.
- **Theme Customization:** Switch between light and dark themes.
- **Settings Management:** Configure app preferences, such as theme and notifications.

## 🛠️ Tech Stack

- **Frontend:** Flutter
- **Backend:** REST API (implementation not included, but the app interacts with one)
- **Database:** SQLite (using `sqflite` package)
- **State Management:** Provider
- **HTTP Client:** `http` package
- **Local Notifications:** `flutter_local_notifications` package
- **Shared Preferences:** `shared_preferences` package
- **Timezone Handling:** `timezone` and `flutter_timezone` packages
- **UI Library:** Material Design
- **Fonts:** Google Fonts
- **Asynchronous Operations:** `dart:async`
- **JSON Handling:** `dart:convert`

## 📦 Getting Started

Follow these instructions to get the project up and running on your local machine.

### Prerequisites

- Flutter SDK installed (`sdk: ^3.9.0`)
- Dart SDK (included with Flutter)
- Android SDK or iOS development environment (if targeting mobile platforms)

### Installation

1.  Clone the repository:

    ```bash
    git clone https://github.com/mhmdnurulkarim/restaurant_app.git
    cd restaurant_app
    ```

2.  Get the dependencies:

    ```bash
    flutter pub get
    ```

### Running Locally

1.  Connect a device or start an emulator.
2.  Run the app:

    ```bash
    flutter run
    ```

## 💻 Usage

The application provides a user-friendly interface for exploring restaurants.

- **Home Screen:** Displays a list of restaurants. Use the search bar to find specific restaurants.
- **Detail Screen:** Tap on a restaurant card to view detailed information, including reviews and menus.
- **Favorites Screen:** Access your saved favorite restaurants.
- **Settings Screen:** Customize app preferences, such as theme mode and notification settings.

## 📂 Project Structure

```
restaurant_app/
├── lib/
│   ├── data/
│   │   ├── api/
│   │   │   └── api_services.dart
│   │   ├── local/
│   │   │   ├── local_database_service.dart
│   │   │   ├── local_notification_service.dart
│   │   │   └── shared_preferences_service.dart
│   │   ├── model/
│   │   │   ├── restaurant.dart
│   │   │   └── restaurant_response.dart
│   ├── provider/
│   │   ├── app_provider.dart
│   │   ├── index_nav_provider.dart
│   ├── screen/
│   │   ├── detail/
│   │   │   └── detail_screen.dart
│   │   ├── home/
│   │   │   └── home_screen.dart
│   │   ├── main/
│   │   │   └── main_screen.dart
│   ├── utils/
│   │   └── navigation_route.dart
│   ├── widgets/
│   │   └── restaurant_card_widget.dart
│   └── main.dart
├── pubspec.yaml
├── README.md
```

## 📸 Screenshots

(Screenshots will be added here)

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1.  Fork the repository.
2.  Create a new branch for your feature or bug fix.
3.  Make your changes and commit them with clear, concise messages.
4.  Submit a pull request.

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 📬 Contact

If you have any questions or suggestions, feel free to contact me at [mhmdnurulkarim@example.com](mailto:mhmdnurulkarim@example.com).

## 💖 Thanks Message

Thank you for checking out the Restaurant App! We hope you find it useful and enjoyable. Your feedback and contributions are greatly appreciated.
