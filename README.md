# 🌦️ Clima Flutter - Weather Application

A modern weather application built with Flutter that provides real-time weather information based on the user's location or a searched city.

The app uses weather APIs to fetch live data and displays temperature, weather conditions, and location-based forecasts with a clean and responsive user interface.

---

## 📱 App Preview

### Screenshots

<p align="center">
  <img src="screenshots/Screenshot_1.png" width="250"/>
  <img src="screenshots/Screenshot_2.png" width="250"/>
  <img src="screenshots/Screenshot_3.png" width="250"/>
</p>

<p align="center">
  <img src="screenshots/Screenshot_4.png" width="250"/>
  <img src="screenshots/Screenshot_5.png" width="250"/>
  <img src="screenshots/Screenshot_6.png" width="250"/>
</p>


### Demo

<p align="center">
  <img src="screenshots/demo.gif" width="300"/>
</p>

---

# ✨ Features

- 🌍 Get weather information based on current user location
- 🔎 Search weather by city name
- 🌡️ Display current temperature
- ☁️ Dynamic weather icons based on weather conditions
- 💬 Weather-based messages
- ⚠️ Error handling for invalid city names
- ⏳ Loading indicator during API requests
- 📱 Responsive UI design

---

# 🛠️ Technologies Used

- Flutter
- Dart
- REST API
- HTTP package
- Geolocation services
- JSON parsing
- Async programming
- Material Design

---

# 📂 Project Structure

```
lib/
 ├── screens/
 │    ├── loading_screen.dart
 │    ├── location_screen.dart
 │    └── city_screen.dart
 │
 ├── services/
 │    ├── weather.dart
 │    ├── networking.dart
 │    └── location.dart
 │
 └── utilities/
      └── constants.dart
```
---

# 🚀 Installation & Setup

### 1. Clone the repository

```bash
git clone https://github.com/your-username/clima_flutter.git
```

### 2. Navigate to the project folder

```bash
cd clima_flutter
```

### 3. Install dependencies

```bash
flutter pub get
```

### 4. Add your API Key

This project uses a weather API.  
To run the application, you need to create your own API key.

1. Create an account on [OpenWeatherMap](https://openweathermap.org/).

2. Generate your API key.

3. Add your key inside the weather service file:

```
lib/services/weather.dart
```

Replace:

```dart
const APIKey = "YOUR_API_KEY";
```

with your own API key.

---

# ▶️ Run the Application

```bash
flutter run
```
