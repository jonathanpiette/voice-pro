# 🎵 Vocal Trainer App

A multiplatform vocal training application built with Flutter, featuring guided MIDI exercises for voice development.

## 📱 Overview

Vocal Trainer is a comprehensive offline vocal training application that allows users to:
- Follow guided vocal exercises with MIDI playback
- Practice with a virtual piano keyboard
- Track training history and progress
- Customize exercises (tempo, pitch, voice range)
- Follow predefined exercise flows

## 🏗️ Architecture

The app follows **MVVM (Model-View-ViewModel)** architecture with clear separation of concerns:

```
lib/
├── data/           # Database, preferences, local storage
├── models/         # Data models (Exercise, Flow, Session, etc.)
├── repositories/   # Data access layer
├── services/       # Business logic (MIDI player, settings, etc.)
├── viewmodels/     # Presentation logic and state management
├── views/          # UI components
│   ├── screens/    # Full screen pages
│   └── widgets/    # Reusable UI components
├── utils/          # Helpers and utilities
└── config/         # App configuration
```

## ✨ Features

### 🎼 MIDI Player Module
- Load and play MIDI files with SoundFont (.sf2)
- Control: play, pause, stop
- Adjustable tempo, transpose, volume
- Uses `flutter_midi_pro` plugin

### 🎹 Virtual Keyboard Module
- Interactive piano display
- Real-time note highlighting during playback
- Uses `flutter_piano_pro` plugin

### 📚 Exercise Management
- Local exercise library
- Metadata: name, description, duration, difficulty
- Organized by voice type and skill level

### ⚙️ Settings & Customization
- Voice range presets (Soprano, Alto, Tenor, Bass)
- Default volume, tempo settings
- Light/dark theme support
- Persistent via `shared_preferences`

### 🔁 Flow System
- Chain multiple exercises together
- Automatic progression
- Track complete workout sessions

### 📊 History & Progress
- SQLite-based session tracking
- Statistics: total practice time, recent sessions
- Session details: date, duration, exercise/flow info

## 🛠️ Tech Stack

- **Framework**: Flutter 3.0+
- **State Management**: Provider
- **Navigation**: go_router
- **Database**: sqflite
- **Audio**: flutter_midi_pro
- **UI Components**: flutter_piano_pro

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.0 or higher
- Dart SDK 3.0 or higher

### Installation

1. Clone the repository
```bash
git clone <repository-url>
cd vocal_trainer
```

2. Install dependencies
```bash
flutter pub get
```

3. Run the app
```bash
flutter run
```

### Platform-specific setup

#### iOS
- Minimum iOS version: 12.0

#### Android
- Minimum SDK: 21 (Android 5.0)

#### Web
- Supported on modern browsers

#### Desktop
- Windows, macOS, Linux supported

## 📂 Project Structure

### Core Modules

#### MIDI Player Service (`lib/services/midi_player_service.dart`)
Handles all MIDI playback functionality including tempo, transpose, and volume control.

#### Exercise Repository (`lib/repositories/exercise_repository.dart`)
Manages exercise data loading and metadata.

#### Settings Service (`lib/services/settings_service.dart`)
Handles user preferences and app configuration.

#### History Database (`lib/data/history_database.dart`)
SQLite database for tracking practice sessions.

## 🎯 Roadmap

- [x] Project setup and architecture
- [x] MVVM structure implementation
- [x] MIDI player module
- [x] Virtual keyboard module
- [x] Exercise management
- [x] Settings & customization
- [x] Flow system
- [x] History tracking
- [ ] UI implementation
- [ ] Sample exercises
- [ ] Testing suite
- [ ] Documentation

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- flutter_midi_pro for MIDI playback
- flutter_piano_pro for the virtual keyboard
