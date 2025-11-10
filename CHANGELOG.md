# Changelog

All notable changes to the Vocal Trainer project will be documented in this file.

## [1.0.0] - 2025-11-10

### Initial Release

#### Added
- Complete MVVM architecture implementation
- Core models: Exercise, Flow, Session, VoiceRange
- SQLite database for session history tracking
- MIDI player service with tempo, transpose, and volume control
- Settings service with SharedPreferences persistence
- Exercise and Flow repositories
- Four main screens:
  - Home screen with exercises and flows
  - Player screen with MIDI playback controls
  - History screen with session tracking and statistics
  - Settings screen with customization options
- Navigation with go_router
- Provider state management
- Material Design 3 theming
- Light and dark theme support
- Sample exercises and flows JSON data
- Comprehensive documentation

#### Features
- **Exercise Library**: Browse and search vocal exercises
- **Flow System**: Predefined exercise sequences
- **MIDI Playback**: Play MIDI files with adjustable parameters
- **Voice Range Settings**: Preset voice types (Soprano, Alto, Tenor, Bass, etc.)
- **Practice History**: Track all training sessions with statistics
- **Customization**: Adjustable tempo, key, volume
- **Offline First**: No internet required for core functionality

#### Technical
- Flutter 3.0+ compatible
- Multi-platform support (iOS, Android, Web, Desktop)
- Clean architecture with separation of concerns
- Reactive state management with Provider
- Type-safe navigation with go_router
- Local data persistence with sqflite and shared_preferences

#### Documentation
- Comprehensive README
- Implementation guide
- Architecture documentation
- Asset guidelines
- Code comments and documentation

### Known Limitations
- MIDI playback implementation requires testing with actual plugins
- Virtual keyboard is a placeholder (flutter_piano_pro integration pending)
- Flow player not yet implemented
- Tempo and transpose controls need plugin-specific implementation
- No voice recording or pitch analysis yet

### Future Enhancements
- Complete flutter_midi_pro integration
- Add flutter_piano_pro keyboard with note highlighting
- Implement flow player with auto-advance
- Add voice recording and playback
- Pitch detection and analysis
- Custom exercise creator
- Cloud sync for history
- Social features (share progress, compete with friends)
- More exercise categories and variations
- Tutorial and onboarding flow
- Accessibility improvements
- Performance optimizations

---

## Version History

- **1.0.0** (2025-11-10): Initial project setup and architecture implementation
