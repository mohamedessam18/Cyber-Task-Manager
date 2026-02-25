# Cyber Task Manager - Project Structure

```
cyber_task_manager/
│
├── 📁 android/                    # Android platform files (auto-generated)
├── 📁 ios/                        # iOS platform files (auto-generated)
├── 📁 assets/
│   └── 📁 images/                 # Image assets folder
│
├── 📁 lib/                        # Main source code
│   │
│   ├── 📁 models/                 # Data models
│   │   └── task_model.dart        # Task entity with enums and sample data
│   │
│   ├── 📁 providers/              # State management (Provider pattern)
│   │   ├── task_provider.dart     # Task CRUD operations and statistics
│   │   └── theme_provider.dart    # Theme customization state
│   │
│   ├── 📁 screens/                # UI screens
│   │   ├── login_screen.dart      # Cyberpunk login interface
│   │   ├── main_navigation.dart   # Bottom navigation with FAB
│   │   ├── dashboard_screen.dart  # Statistics and overview
│   │   ├── tasks_screen.dart      # Task list with filters
│   │   ├── add_task_screen.dart   # Create new task form
│   │   └── settings_screen.dart   # App configuration
│   │
│   ├── 📁 themes/                 # Theme configuration
│   │   └── cyber_theme.dart       # Colors, typography, component themes
│   │
│   ├── 📁 utils/                  # Utility functions
│   │   └── helpers.dart           # Date formatting, validators, extensions
│   │
│   ├── 📁 widgets/                # Reusable UI components
│   │   ├── animated_background.dart   # Grid animation background
│   │   ├── cyber_app_bar.dart         # Custom app bar with neon styling
│   │   ├── neon_button.dart           # Glowing button widget
│   │   ├── neon_input.dart            # Glowing text input widget
│   │   ├── stat_card.dart             # Dashboard statistics card
│   │   ├── status_badge.dart          # Status/priority indicator badges
│   │   ├── task_card.dart             # Task list item card
│   │   └── widgets.dart               # Widget exports barrel file
│   │
│   └── main.dart                  # Application entry point
│
├── 📄 .gitignore                  # Git ignore rules
├── 📄 analysis_options.yaml       # Dart linting configuration
├── 📄 LICENSE                     # MIT License
├── 📄 PROJECT_STRUCTURE.md        # This file
├── 📄 pubspec.yaml                # Dependencies and project metadata
└── 📄 README.md                   # Project documentation
```

## File Purposes

### Core Files
| File | Purpose |
|------|---------|
| `main.dart` | App initialization, Provider setup, MaterialApp configuration |
| `pubspec.yaml` | Project dependencies, assets, version info |

### Models
| File | Purpose |
|------|---------|
| `task_model.dart` | Task entity, enums (Status/Priority), sample data |

### Providers (State Management)
| File | Purpose |
|------|---------|
| `task_provider.dart` | Task CRUD, filtering, statistics, search |
| `theme_provider.dart` | Dark mode, neon effects, accent colors, glow intensity |

### Screens
| File | Purpose |
|------|---------|
| `login_screen.dart` | Authentication UI with cyberpunk styling |
| `main_navigation.dart` | Bottom nav bar with custom add button |
| `dashboard_screen.dart` | Statistics cards, progress bar, recent tasks |
| `tasks_screen.dart` | Full task list with filters and search |
| `add_task_screen.dart` | Form for creating new tasks |
| `settings_screen.dart` | Theme settings, data management, app info |

### Theme
| File | Purpose |
|------|---------|
| `cyber_theme.dart` | Color palette, typography, component themes, glow effects |

### Utils
| File | Purpose |
|------|---------|
| `helpers.dart` | Date formatting, string extensions, dialog helpers |

### Widgets
| File | Purpose |
|------|---------|
| `animated_background.dart` | Custom painter with animated grid pattern |
| `cyber_app_bar.dart` | Styled app bar with gradient and glow |
| `neon_button.dart` | Animated button with pulsing glow effect |
| `neon_input.dart` | Text field with focus glow animation |
| `stat_card.dart` | Dashboard statistic card with icon and value |
| `status_badge.dart` | Filterable status/priority badges |
| `task_card.dart` | Task item with status, priority, tags, actions |

## Architecture Pattern

This project follows a **simplified Clean Architecture** approach:

```
UI Layer (Screens + Widgets)
    ↓
State Layer (Providers)
    ↓
Data Layer (Models + Mock Data)
```

### Key Principles
1. **Separation of Concerns**: UI, logic, and data are separated
2. **Reusability**: Widgets are designed to be reusable across screens
3. **Testability**: Providers can be tested independently
4. **Maintainability**: Clear folder structure and naming conventions

## Dependencies

### Production Dependencies
```yaml
dependencies:
  flutter: sdk
  cupertino_icons: ^1.0.6
  provider: ^6.1.1          # State management
  google_fonts: ^6.1.0      # Typography
  flutter_animate: ^4.3.0   # Animations
  intl: ^0.19.0             # Date formatting
```

### Dev Dependencies
```yaml
dev_dependencies:
  flutter_test: sdk
  flutter_lints: ^3.0.1     # Dart best practices
```

## How to Navigate the Code

1. **Start with `main.dart`** - See how the app is initialized
2. **Check `cyber_theme.dart`** - Understand the color system
3. **Explore `task_model.dart`** - See the data structure
4. **Review providers** - Understand state management
5. **Browse screens** - See how UI is built
6. **Study widgets** - Learn reusable component patterns

## Design System

### Colors
- Primary: Neon Cyan (#00FFFF)
- Secondary: Neon Purple (#BF00FF)
- Success: Neon Green (#00FF41)
- Warning: Neon Orange (#FF8000)
- Error: Neon Red (#FF0040)

### Typography
- Headers: Orbitron (futuristic)
- Labels: Share Tech Mono (terminal-style)
- Body: Roboto Mono (readable monospace)

### Spacing
- Base unit: 8px
- Small: 8px, 12px
- Medium: 16px, 20px
- Large: 24px, 32px

### Border Radius
- Small: 8px (buttons, inputs)
- Medium: 12px (cards)
- Large: 16px (modals)
- Full: Circle (avatars, icons)
