# Notes App - Local Data Persistence Demo

A comprehensive Flutter application demonstrating local data persistence using both **SQLite** and **SharedPreferences**.

## 📱 What This App Does

This is a fully-functional note-taking application that stores:
- **Notes** (using SQLite): Full CRUD operations for creating, reading, updating, and deleting notes
- **App Settings** (using SharedPreferences): User preferences like sort order, view mode, and default category

All data persists across app restarts, demonstrating proper local storage implementation in Flutter.

## 🗄️ Storage Implementation

### SQLite Database (Notes Storage)
- **What it stores**: Complete note objects with title, content, category, timestamps
- **Why**: SQLite is ideal for structured, relational data that requires complex querying
- **Features**:
  - Auto-incrementing primary keys
  - Timestamp tracking (created/updated)
  - Category organization
  - Efficient querying and sorting

### SharedPreferences (Settings Storage)
- **What it stores**: Key-value pairs for app preferences
  - Sort order (newest/oldest/by title)
  - View mode (list/grid)
  - Default category for new notes
  - First-run flag
- **Why**: SharedPreferences is perfect for simple configuration data that doesn't need relational structure

## 🚀 How to Run

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Android Studio / VS Code with Flutter extensions
- Android Emulator or iOS Simulator (or physical device)

### Installation Steps

1. **Create new Flutter project**
```bash
   flutter create notes_app
   cd notes_app
```

2. **Replace all files with the provided code**
   - Copy all 9 files into your project
   - Make sure file structure matches

3. **Install dependencies**
```bash
   flutter pub get
```

4. **Run the app**
```bash
   flutter run
```

## 🧪 Testing Persistence

### Test SQLite Persistence (Notes)
1. Launch the app
2. Create at least 5 notes with different categories
3. Edit some notes to test updates
4. **Close the app completely** (swipe away from recent apps)
5. Reopen the app
6. ✅ **Verify**: All notes are still there with correct data

### Test SharedPreferences Persistence (Settings)
1. Open Settings from the top-right menu
2. Change sort order to "Oldest First"
3. Change view mode to "Grid"
4. Change default category to "Work"
5. **Close the app completely**
6. Reopen the app
7. ✅ **Verify**: 
   - Notes are sorted by oldest first
   - Notes display in grid view
8. Create a new note
9. ✅ **Verify**: Default category is "Work"

## 📊 Data Format

### SQLite Schema
```sql
CREATE TABLE notes (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,
  content TEXT NOT NULL,
  category TEXT NOT NULL,
  createdAt INTEGER NOT NULL,
  updatedAt INTEGER NOT NULL
)
```

### SharedPreferences Keys
```dart
{
  "sort_order": "newest" | "oldest" | "title",
  "view_mode": "list" | "grid",
  "default_category": "General" | "Work" | "Personal" | "Ideas" | "Shopping" | "Important",
  "first_run": true | false
}
```

## 🛡️ Edge Cases Handled

1. **First Run (Empty State)**: Shows welcome dialog and empty state UI
2. **Corrupted Database**: Try-catch blocks prevent crashes, returns empty lists
3. **Invalid Preferences**: All getters provide sensible defaults
4. **Null/Empty Input**: Form validation requires minimum content
5. **Concurrent Modification**: Refresh after operations, null-safe handling
6. **Database Init Failure**: Singleton pattern with error logging

## 📁 Project Structure
```
lib/
├── main.dart                    # App entry point
├── home_screen.dart            # Main notes list screen
├── add_edit_note_screen.dart   # Create/edit note form
├── settings_screen.dart        # App settings management
├── note_model.dart             # Note data model
├── database_helper.dart        # SQLite operations
└── preferences_helper.dart     # SharedPreferences operations
```

## ✨ Features

- ✅ Full CRUD operations for notes
- ✅ SQLite persistence
- ✅ SharedPreferences for settings
- ✅ 6 note categories with color coding
- ✅ Multiple sort options
- ✅ List and Grid view modes
- ✅ Timestamp tracking
- ✅ Empty state handling
- ✅ Form validation
- ✅ Error handling
- ✅ Delete confirmations

## 👨‍💻 Development Notes

- **Flutter Version**: 3.0+
- **Dart Version**: 3.0+
- **Key Dependencies**:
  - `shared_preferences: ^2.2.2`
  - `sqflite: ^2.3.0`
  - `path: ^1.8.3`
  - `intl: ^0.18.1`

---

