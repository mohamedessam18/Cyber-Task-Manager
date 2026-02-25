# Cyber Task Manager

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-00FFFF?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-3.x-00FF41?style=for-the-badge&logo=dart&logoColor=white" alt="Dart">
  <img src="https://img.shields.io/badge/License-MIT-BF00FF?style=for-the-badge" alt="License">
</p>

<p align="center">
  <strong>A cyberpunk/hacker-style task management app with dark futuristic UI</strong>
</p>

---

## 🎮 Project Overview

**Cyber Task Manager** is a visually stunning Flutter application that reimagines task management through a cyberpunk lens. With neon glow effects, hacker-style typography, and a dark futuristic interface, this app transforms mundane task tracking into an immersive digital experience.

> ⚠️ **Note**: This is a **MOCK PROJECT** created for demonstration and educational purposes. It uses local state management with no backend integration.

---

## 🌆 Cyber Theme Philosophy

The cyberpunk aesthetic draws inspiration from:
- **Blade Runner** neon-noir visuals
- **The Matrix** digital rain and terminal aesthetics
- **Cyberpunk 2077** futuristic UI elements
- Classic hacker terminal interfaces

### Design Principles
- **Dark Mode First**: Deep blacks and dark grays as the foundation
- **Neon Accents**: Cyan, green, purple, and pink glow effects
- **Terminal Typography**: Monospace and futuristic fonts
- **Glowing Elements**: Box shadows and text shadows create the neon effect
- **Grid Patterns**: Subtle animated backgrounds reminiscent of digital spaces

---

## 👥 Target Users

This application is designed for:
- **Tech Enthusiasts** who appreciate cyberpunk aesthetics
- **Developers** looking for UI/UX inspiration
- **Flutter Learners** studying state management and theming
- **Designers** exploring futuristic interface patterns
- **Gamers** who want their productivity tools to match their style

---

## ✨ Features (MOCK)

### Core Functionality
| Feature | Description | Status |
|---------|-------------|--------|
| 🔐 Login Screen | Cyberpunk-styled authentication UI | ✅ Implemented |
| 📊 Dashboard | Task statistics and overview | ✅ Implemented |
| 📋 Task List | Browse, filter, and search tasks | ✅ Implemented |
| ➕ Add Task | Create new tasks with details | ✅ Implemented |
| ⚙️ Settings | Customize theme and preferences | ✅ Implemented |

### Task Management
- ✅ Create, read, update, delete (CRUD) operations
- ✅ Status tracking: To-Do → In Progress → Done
- ✅ Priority levels: Low, Medium, High
- ✅ Tag system for categorization
- ✅ Due date assignment
- ✅ Search and filter functionality

### UI/UX Features
- 🌈 Animated neon glow effects
- 🎨 Multiple accent color options
- 💫 Smooth page transitions
- 📱 Responsive design
- 🎯 Interactive hover states
- ⚡ Real-time statistics updates

---

## 🛠️ Tech Stack

### Framework & Language
- **Flutter** 3.x - UI framework
- **Dart** 3.x - Programming language

### State Management
- **Provider** - Simple and efficient state management

### UI Dependencies
- **google_fonts** - Hacker-style typography (Share Tech Mono, Orbitron)
- **flutter_animate** - Smooth animations and transitions
- **intl** - Date formatting and localization

### Design
- **Material Design 3** - Base design system
- **Custom Cyberpunk Theme** - Extended color palette and styling

---

## 📱 Screens Overview

### 1. Login Screen
<p align="center">
  <strong>Cyberpunk Authentication Interface</strong>
</p>

- Animated background with grid pattern
- Neon-glowing input fields
- Pulsing login button
- Security-themed visual elements
- **Mock**: Any credentials work for login

### 2. Dashboard Screen
<p align="center">
  <strong>Mission Control Center</strong>
</p>

- Real-time task statistics cards
- Progress visualization
- Recent operations list
- Status breakdown (To-Do / In Progress / Done)
- Priority indicators

### 3. Tasks List Screen
<p align="center">
  <strong>Operations Database</strong>
</p>

- Search functionality
- Status filters (All, To-Do, In Progress, Done)
- Priority filters (All, Low, Medium, High)
- Interactive task cards
- Quick status toggle
- Delete with confirmation

### 4. Add Task Screen
<p align="center">
  <strong>New Operation Form</strong>
</p>

- Title and description inputs
- Priority level selector
- Status selector
- Due date picker
- Tag management system
- Form validation

### 5. Settings Screen
<p align="center">
  <strong>System Configuration</strong>
</p>

- Dark mode toggle
- Neon effects toggle
- Glow intensity slider
- Accent color picker (8 colors)
- Data management options
- Application information

---

## 🚀 How to Run

### Prerequisites
- Flutter SDK 3.0 or higher
- Dart SDK 3.0 or higher
- Android Studio / VS Code
- Android Emulator / iOS Simulator / Physical Device

### Installation Steps

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/cyber_task_manager.git
   cd cyber_task_manager
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Build for Production

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release
```

---

## 📁 Project Structure

```
cyber_task_manager/
├── lib/
│   ├── main.dart                 # Application entry point
│   ├── models/
│   │   └── task_model.dart       # Task data model
│   ├── providers/
│   │   ├── task_provider.dart    # Task state management
│   │   └── theme_provider.dart   # Theme state management
│   ├── screens/
│   │   ├── login_screen.dart     # Authentication screen
│   │   ├── main_navigation.dart  # Bottom navigation
│   │   ├── dashboard_screen.dart # Dashboard overview
│   │   ├── tasks_screen.dart     # Task list screen
│   │   ├── add_task_screen.dart  # Add task form
│   │   └── settings_screen.dart  # Settings screen
│   ├── themes/
│   │   └── cyber_theme.dart      # Cyberpunk theme configuration
│   ├── utils/
│   │   └── helpers.dart          # Utility functions
│   └── widgets/
│       ├── animated_background.dart  # Animated grid background
│       ├── cyber_app_bar.dart        # Custom app bar
│       ├── neon_button.dart          # Glowing button widget
│       ├── neon_input.dart           # Glowing input widget
│       ├── stat_card.dart            # Statistics card
│       ├── status_badge.dart         # Status indicator badge
│       └── task_card.dart            # Task item card
├── pubspec.yaml                  # Dependencies
├── analysis_options.yaml         # Lint rules
└── README.md                     # This file
```

---

## 🎨 Color Palette

### Neon Colors
| Color | Hex Code | Usage |
|-------|----------|-------|
| Neon Cyan | `#00FFFF` | Primary accent |
| Neon Green | `#00FF41` | Success, completion |
| Neon Purple | `#BF00FF` | Secondary accent |
| Neon Pink | `#FF00FF` | Highlights |
| Neon Blue | `#0080FF` | Information |
| Neon Orange | `#FF8000` | Warning, in-progress |
| Neon Red | `#FF0040` | Error, high priority |
| Neon Yellow | `#FFFF00` | Medium priority |

### Background Colors
| Color | Hex Code | Usage |
|-------|----------|-------|
| Deep Black | `#0A0A0F` | Main background |
| Dark Grey | `#1A1A2E` | Card backgrounds |
| Mid Grey | `#2D2D44` | Input backgrounds |
| Light Grey | `#3D3D5C` | Borders, dividers |

---

## ⚠️ Limitations

This is a **MOCK PROJECT** with the following limitations:

1. **No Backend Integration**
   - All data is stored in memory
   - Data is lost when app is closed
   - No cloud synchronization

2. **No Real Authentication**
   - Login screen is UI-only
   - Any credentials work
   - No user sessions or security

3. **No Persistence**
   - No local database (SQLite, Hive, etc.)
   - No SharedPreferences
   - Sample data resets on app restart

4. **No Network Operations**
   - No API calls
   - No internet connectivity required
   - No real-time updates

5. **Mock Data Only**
   - Pre-populated with sample tasks
   - Random IDs generated
   - No data validation beyond forms

---

## 🔮 Future Enhancements

Potential improvements for a production version:

- [ ] **Backend Integration** - Firebase, Supabase, or custom API
- [ ] **Local Persistence** - SQLite or Hive for offline storage
- [ ] **Real Authentication** - Firebase Auth or OAuth
- [ ] **Push Notifications** - Task reminders and deadlines
- [ ] **Cloud Sync** - Multi-device synchronization
- [ ] **Dark/Light Theme** - Full theme switching
- [ ] **Animations** - More complex micro-interactions
- [ ] **Widgets** - Home screen widgets for quick access
- [ ] **Export/Import** - Data backup and restore
- [ ] **Analytics** - Task completion statistics

---

## 🤝 Contributing

Contributions are welcome! This is an open-source project for educational purposes.

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

- **Flutter Team** for the amazing framework
- **Google Fonts** for the cyberpunk typography
- **Cyberpunk genre** artists and designers for inspiration
- **Open source community** for the incredible packages

---

## 📞 Contact

For questions or suggestions, feel free to reach out:

- GitHub: [@yourusername](https://github.com/yourusername)
- Email: your.email@example.com

---

<p align="center">
  <strong>Built with 💜 and neon lights</strong>
</p>

<p align="center">
  <code>System.out.println("Stay productive, stay cyberpunk!");</code>
</p>
