# 📇 Contactly

**VortexTech App Development Internship — Week 3 of 4**
*Connect Your App to a Live API*

A Flutter contacts directory that fetches live data from a public REST API and renders it in a clean, modern card-based UI — complete with gradient avatars, pull-to-refresh, and graceful error handling.

---

## ✨ Features

- 🔄 **Live API integration** — fetches real data from [JSONPlaceholder](https://jsonplaceholder.typicode.com/users) using the `http` package
- ⏳ **Loading state** — animated spinner while data is being fetched
- ⚠️ **Error handling** — clear error message with a "Try Again" button if the request fails (tested with no internet connection)
- 🔃 **Manual refresh** — both a pull-to-refresh gesture and a refresh button in the app bar
- 🎨 **Modern UI** — rounded cards, soft shadows, gradient avatar tiles, colored icons, and generous spacing
- 📱 Fully responsive layout, tested on Chrome (web)

## 🛠️ Tech Stack

- **Flutter** / Dart
- [`http`](https://pub.dev/packages/http) package for network requests
- `dart:convert` for JSON parsing
- `StatefulWidget` + `setState` for state management

## 🚀 How to Run

1. Clone the repository:
   ```bash
   git clone https://github.com/YOUR-USERNAME/vortextech-appdev-week3.git
   cd vortextech-appdev-week3
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```
   Select your preferred device/browser when prompted (tested on Chrome).

## 📂 Project Structure

```
lib/
└── main.dart   # Entire app — API fetch logic, state handling, and UI
```

## 🌐 API Used

**JSONPlaceholder** (`https://jsonplaceholder.typicode.com/users`) — a free fake REST API used for testing and prototyping. The app performs real, live HTTP requests and JSON parsing against it; only the displayed names/roles/locations are stylized for presentation.

## 🧪 What Was Tested

- ✅ Data loads and displays correctly on first launch
- ✅ Pull-to-refresh reloads the list
- ✅ Refresh button reloads the list
- ✅ Disabling internet triggers the error state instead of crashing
- ✅ "Try Again" successfully recovers once internet is restored

---

**VortexTech Internship Program 2026**
