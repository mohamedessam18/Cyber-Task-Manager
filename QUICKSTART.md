# Cyber Task Manager - Quick Start Guide

## 🚀 Get Started in 3 Minutes

### Step 1: Install Flutter
Make sure you have Flutter installed (version 3.0 or higher):
```bash
flutter --version
```

If not installed, get it from: https://flutter.dev/docs/get-started/install

### Step 2: Get Dependencies
```bash
cd cyber_task_manager
flutter pub get
```

### Step 3: Run the App
```bash
flutter run
```

That's it! The app will launch on your connected device or emulator.

---

## 📱 First Time Experience

### Login Screen
- **Any username and password works** (this is a mock app)
- Tap "INITIALIZE SESSION" to enter

### Dashboard
- View your task statistics
- See recent operations
- Check mission progress

### Add Your First Task
1. Tap the **+** button in the center of the bottom nav
2. Fill in the operation details
3. Select priority and status
4. Tap "CREATE OPERATION"

### Browse Tasks
- Use the **TASKS** tab to see all operations
- Filter by status or priority
- Search for specific tasks
- Toggle status by tapping the circle icon

### Customize Settings
- Go to **SETTINGS** tab
- Toggle neon effects
- Adjust glow intensity
- Pick your accent color
- Manage data

---

## 🎨 Customization Options

### Available Accent Colors
- Cyan (default)
- Green
- Purple
- Pink
- Blue
- Orange
- Red
- Yellow

### Glow Intensity
- 0% = No glow effects
- 50% = Subtle glow
- 100% = Full neon (default)
- 200% = Maximum glow

---

## 🛠️ Development Commands

```bash
# Run in debug mode
flutter run

# Run in release mode
flutter run --release

# Build APK
flutter build apk

# Build iOS
flutter build ios

# Run tests
flutter test

# Analyze code
flutter analyze

# Format code
flutter format .
```

---

## 📂 Project Navigation

| What you want to do | Where to look |
|---------------------|---------------|
| Change colors | `lib/themes/cyber_theme.dart` |
| Add a new screen | `lib/screens/` |
| Modify task logic | `lib/providers/task_provider.dart` |
| Change animations | `lib/widgets/animated_background.dart` |
| Update typography | `lib/themes/cyber_theme.dart` |
| Add new widget | `lib/widgets/` |

---

## 🔧 Troubleshooting

### Common Issues

**Issue**: `flutter command not found`
**Solution**: Add Flutter to your PATH environment variable

**Issue**: Build fails with dependency errors
**Solution**: Run `flutter clean` then `flutter pub get`

**Issue**: Fonts not loading
**Solution**: Run `flutter pub get` to download Google Fonts

**Issue**: App crashes on startup
**Solution**: Check Flutter doctor: `flutter doctor -v`

---

## 📚 Learn More

- [Flutter Documentation](https://docs.flutter.dev)
- [Provider Package](https://pub.dev/packages/provider)
- [Flutter Animate](https://pub.dev/packages/flutter_animate)
- [Google Fonts](https://fonts.google.com)

---

## 💡 Tips

1. **Hot Reload**: Press `r` in terminal to see changes instantly
2. **Hot Restart**: Press `R` for full app restart
3. **Quit**: Press `q` to stop the app
4. **Debug**: Use VS Code or Android Studio for debugging

---

**Enjoy your cyberpunk task management experience! 🌆✨**
