# 🎵 Melodify - Premium Music Platform

Melodify is a premium music player and discovery application built with Flutter. It offers a state-of-the-art user interface, smooth transitions, and a comprehensive suite of features for an unparalleled listening experience.

**Project Goal**: To provide a comprehensive audio entertainment solution focusing on personalization, listener analytics, and social interaction.

⸻

## 📌 Overview / Background

- **Background**: Many local music player apps suffer from rigid UIs and very limited feature sets.
- **Why this project was built**: To demonstrate that a music application can possess premium aesthetics while maintaining rich, scalable functionality.
- **Solution Offered**: Intuitive navigation, annual "Wrapped" analytics, mood-based discovery, and podcast support within a cohesive ecosystem.

⸻

## 📌 Features

### 🌟 Discovery & Charts

- **Top Charts Hub**: Quick access to Global Top 50, Viral 50, and New Releases.
- **Discovery Weekly**: Personalized "Made for You" recommendation algorithms.
- **New Releases**: Explore the latest albums and singles released this week.

### 🧘 Moods & Activities

- **Mood Discovery**: Choose music based on activity (Focus, Workout, Sleep, Party, Travel, Chill).
- **Themed Stations**: Custom interfaces tailored to the user's mood (e.g., Zen for Sleep, Energetic for Workout).

### 📊 Statistics & Analytics

- **Melodify Wrapped**: A high-impact visual summary of your yearly listening habits.
- **Top Artists Analytics**: Deep insights into your most-listened-to artists and peak listening hours.
- **Listening History**: A chronological log of played tracks grouped by date.

### 👥 Social & Community

- **Friends Activity**: Real-time feed of what your friends are currently listening to.
- **Friend Profiles**: Peek into friends' music tastes and public playlists.
- **Shared Playlists**: Collaborate on playlists with other users.

### 💎 Premium & Extras

- **Premium Hub**: Exclusive subscription plans for ad-free listening and HQ audio.
- **Theme Store**: Customize the app's visuals with Glassmorphism or Neon themes.
- **Podcasts Hub**: Popular podcast catalog and episode management.

⸻

## 📌 Tech Stack

- **Framework**: Flutter (Dart)
- **State Management**: GetX (for reactivity and navigation)
- **Service Locator**: get_it
- **Styling**: Custom AppStyle & TColor palette
- **Assets**: Lottie Animations, High-Res PNG Icons

⸻

## 📌 System Architecture

The application follows a **Feature-based MVC** architecture managed by **GetX**:

- **View**: The `lib/pages/` folder contains all UI layers.
- **Controller/Model**: The `lib/models/` folder manages business logic and reactive data.
- **Widgets**: The `lib/widget/` folder for reusable UI components.

⸻

## 📌 Installation Guide

- **Requirements**:
  - Flutter SDK (v3.0.0 or later)
  - CocoaPods (for macOS/iOS users)
  - Android Studio / Xcode

- **Step-by-step**:
  1. Clone this repository.
  2. Run `flutter pub get` in the terminal to download dependencies.
  3. For iOS, run `cd ios && pod install`.
  4. Launch the app with `flutter run`.

⸻

## 📌 Usage

1.  **Splash Screen**: The app starts with the Melodify logo for 3 seconds.
2.  **Main Navigation**: Use the Bottom Tab to switch between Home, Songs, Search, Downloads, and Profile.
3.  **Explore**: Open the Drawer (sidebar) to access specialized features like **Wrapped**, **Podcasts**, or the **Premium Hub**.
4.  **Playback**: Tap any song to open the **Main Player** with full controls (Equalizer, Lyrics, Queue).

⸻

## 📌 Folder Structure

```text
lib/
├── pages/             # All application pages (Charts, Moods, Stats, etc.)
├── models/            # Logic & State Management using GetX
├── widget/            # Reusable components (Song Row, Playlist Cell, etc.)
├── AppStyle.dart      # Global styling, colors (TColor), and themes
└── main.dart          # Application entry point
```

⸻

## 📌 Roadmap / Future Development

- [ ] Firebase Auth & Firestore integration for cloud sync.
- [ ] Real offline local storage implementation (Hive/SQFlite).
- [ ] Spotify/YouTube Music API integration.
- [ ] AI Chatbot for music recommendations via voice commands.

⸻

## 📌 Contributing

1. Fork the Project.
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`).
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`).
4. Push to the Branch (`git push origin feature/AmazingFeature`).
5. Open a Pull Request.

⸻

## 📌 License

Distributed under the **MIT License**. See `LICENSE` for more information.

⸻

## 📌 Author / Credits

- **Rizky Eka** - Lead Developer
- Contact: [rizky28eka@gmail.com](mailto:rizky28eka@gmail.com)
