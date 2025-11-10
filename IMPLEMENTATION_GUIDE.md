# 🚀 Vocal Trainer Implementation Guide

This guide will help you complete the implementation and get the app running.

## 📋 Prerequisites

Before you begin, ensure you have:
- Flutter SDK 3.0 or higher installed
- Dart SDK 3.0 or higher
- An IDE (VS Code or Android Studio)
- Basic understanding of Flutter and MVVM architecture

## 🔧 Setup Steps

### 1. Install Flutter Dependencies

```bash
flutter pub get
```

### 2. Add MIDI Files

The app needs MIDI files for exercises. You have two options:

**Option A: Create Simple MIDI Files**
- Use a MIDI editor (MuseScore, GarageBand, etc.)
- Create simple scale patterns
- Save as `.mid` files in `assets/midi/`

**Option B: Use Sample MIDI Files**
- Download free MIDI files from online sources
- Ensure they match the names in `assets/midi/exercises.json`

Required MIDI files:
- `warmup_lip_trill.mid`
- `scale_major.mid`
- `breathing_sustained.mid`
- `intervals_fifths.mid`
- `agility_runs.mid`

### 3. Add SoundFont File

Download a SoundFont (.sf2) file:
```bash
# Example: Download FluidR3_GM soundfont
# Place it as assets/soundfonts/default.sf2
```

Recommended sources:
- [MuseScore SoundFonts](https://musescore.org/en/handbook/3/soundfonts-and-sfz-files)
- [FluidSynth](https://github.com/FluidSynth/fluidsynth/wiki/SoundFont)

### 4. Platform-Specific Setup

#### Android
No additional setup required. The app should work out of the box.

#### iOS
Add the following to `ios/Runner/Info.plist`:
```xml
<key>UIBackgroundModes</key>
<array>
    <string>audio</string>
</array>
```

#### Web
Audio playback on web may have limitations. Test thoroughly.

#### Desktop (Windows/macOS/Linux)
Should work with minimal configuration.

## 🎹 Plugin Integration

### flutter_midi_pro

The current implementation includes placeholder code for `flutter_midi_pro`.

**Important Notes:**
- Check the latest API documentation at [pub.dev](https://pub.dev/packages/flutter_midi_pro)
- The plugin API may have changed since this implementation
- You may need to adjust the following methods:
  - `loadSoundfont()`
  - `loadMidi()`
  - `play()`, `pause()`, `stop()`
  - `setVolume()`

**Alternative:** If `flutter_midi_pro` doesn't meet your needs, consider:
- `flutter_midi_command`
- `flutter_sound`
- `audioplayers` with pre-rendered audio files

### flutter_piano_pro

Currently, a placeholder is shown instead of the actual keyboard.

To integrate:
1. Follow the [flutter_piano_pro documentation](https://pub.dev/packages/flutter_piano_pro)
2. Replace the placeholder in `lib/views/screens/player_screen.dart`
3. Connect the piano to the MIDI player to highlight pressed keys

## 🧪 Testing

### Run on Device/Emulator

```bash
# Android
flutter run -d android

# iOS
flutter run -d ios

# Web
flutter run -d chrome

# Desktop
flutter run -d windows
flutter run -d macos
flutter run -d linux
```

### Run Tests

```bash
# Unit tests
flutter test

# Integration tests (when implemented)
flutter test integration_test
```

## 🐛 Common Issues & Solutions

### Issue: MIDI files not loading
**Solution:**
- Ensure files are in the correct directory
- Verify paths in `exercises.json` match actual files
- Check `pubspec.yaml` has correct asset declarations

### Issue: SoundFont not found
**Solution:**
- Verify `default.sf2` exists in `assets/soundfonts/`
- Check file size (should be several MB)
- Try a different SoundFont file

### Issue: flutter_midi_pro errors
**Solution:**
- Check plugin version compatibility
- Read latest plugin documentation
- Consider alternative audio plugins

### Issue: Database errors
**Solution:**
- Clear app data and restart
- Check SQLite version compatibility
- Verify database initialization in `main.dart`

## 🎨 Customization

### Adding New Exercises

1. Create a MIDI file
2. Add entry to `assets/midi/exercises.json`:
```json
{
  "id": "my_exercise",
  "name": "My Exercise",
  "description": "Description here",
  "instructions": "Instructions here",
  "midiFilePath": "assets/midi/my_exercise.mid",
  "durationSeconds": 120,
  "difficulty": "beginner",
  "category": "warmup",
  "defaultTempo": 100,
  "defaultKey": 0
}
```

### Creating Flows

Add to `assets/midi/flows.json`:
```json
{
  "id": "my_flow",
  "name": "My Flow",
  "description": "Flow description",
  "exerciseIds": ["exercise_1", "exercise_2"],
  "estimatedDurationMinutes": 15,
  "difficulty": "intermediate"
}
```

### Changing Theme Colors

Edit `lib/main.dart`:
```dart
theme: ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.blue, // Change this
    brightness: Brightness.light,
  ),
  useMaterial3: true,
),
```

## 📚 Next Steps

1. **Complete MIDI Integration**
   - Implement actual tempo control
   - Add transpose functionality
   - Test with real MIDI files

2. **Add Virtual Keyboard**
   - Integrate flutter_piano_pro
   - Sync with MIDI playback
   - Add note highlighting

3. **Implement Flow Player**
   - Create flow player screen
   - Add auto-advance logic
   - Show progress indicators

4. **Add More Features**
   - Record and playback user voice
   - Pitch detection and analysis
   - Custom exercise creator
   - Cloud sync for history

5. **Polish UI/UX**
   - Add animations
   - Improve responsiveness
   - Add onboarding tutorial
   - Create custom icons

6. **Testing & Optimization**
   - Write unit tests
   - Add integration tests
   - Performance profiling
   - Battery optimization

## 🤝 Contributing

When contributing:
1. Follow the MVVM architecture
2. Write tests for new features
3. Update documentation
4. Follow Flutter style guide

## 📞 Support

If you encounter issues:
1. Check this guide first
2. Review Flutter and plugin documentation
3. Search for similar issues on GitHub
4. Create a detailed issue report

## 🎯 Architecture Overview

```
lib/
├── config/         # App configuration (routes, constants)
├── data/           # Data layer (database, storage)
├── models/         # Data models
├── repositories/   # Data repositories
├── services/       # Business logic services
├── viewmodels/     # Presentation logic
├── views/          # UI components
│   ├── screens/    # Full screens
│   └── widgets/    # Reusable widgets
└── main.dart       # App entry point
```

Each layer has a specific responsibility:
- **Models**: Define data structures
- **Data**: Handle persistence (SQLite, SharedPreferences)
- **Repositories**: Abstract data access
- **Services**: Implement business logic
- **ViewModels**: Manage UI state and logic
- **Views**: Display UI and handle user interaction

## ✅ Pre-Launch Checklist

- [ ] All MIDI files added
- [ ] SoundFont file added
- [ ] flutter_midi_pro integration tested
- [ ] flutter_piano_pro integration tested
- [ ] Database working correctly
- [ ] Settings persisting properly
- [ ] History tracking functional
- [ ] All screens navigable
- [ ] Tested on target platforms
- [ ] Performance optimized
- [ ] App icon added
- [ ] Splash screen configured
- [ ] Privacy policy created (if needed)
- [ ] App store assets prepared

Good luck with your Vocal Trainer app! 🎵
