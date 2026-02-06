# NewsWatch Flutter Application - Project Documentation

**Student ID**: [YOUR_ID]  
**Project Name**: NewsWatch - News Application  
**Date**: February 6, 2026  
**Framework**: Flutter

---

## 📋 Project Overview

This document provides comprehensive information about the NewsWatch Flutter application developed as part of the Flutter practical examination covering Practicals 1-6.

## 🎯 Task Requirements Met

### News App Requirements:

✅ Multiple widgets and layouts implemented  
✅ User-friendly interface design  
✅ Category-based news browsing  
✅ Headlines display  
✅ Article previews  
✅ Responsive design  
✅ Based on Flutter News Toolkit design principles

---

## 📱 Application Screenshots & Features

### 1. Splash Screen

- **Purpose**: App branding and initialization
- **Features**:
  - NewsWatch logo with animation
  - Gradient background
  - Auto-navigation to login (3 seconds)
- **Widgets Used**: Container, Stack, Icon, Text, AnimationController

### 2. Authentication Screens

#### Login Screen

- **Features**:
  - Email/password input
  - Form validation
  - Remember me checkbox
  - Forgot password link
  - Social login options
  - Sign up navigation
- **Widgets Used**: Form, TextFormField, Checkbox, ElevatedButton, OutlinedButton

#### Sign Up Screen

- **Features**:
  - Full name, email, password inputs
  - Account type selection (Media Reporter/Visitor)
  - Form validation
  - Navigation to login
- **Widgets Used**: Form, TextFormField, Custom account type selector

#### Forgot Password Screen

- **Features**:
  - Email input for reset
  - Validation
  - Success feedback
- **Widgets Used**: Form, TextFormField, SnackBar

### 3. Home Screen (Main News Feed)

- **Features**:
  - Category filter chips (World, Politics, Business, Technology, Sports, Entertainment, Health, Science)
  - News cards with:
    - Cover images
    - BREAKING/LIVE badges
    - Author information
    - Publication date/time
    - View and like counts
    - Category tags
    - Bookmark functionality
  - Pull-to-refresh
  - Bottom navigation bar
- **Widgets Used**: AppBar, ListView.builder, FilterChip, Card, CachedNetworkImage, BottomNavigationBar

### 4. Article Detail Screen

- **Features**:
  - Expandable header with article image
  - Article title and category
  - Author info with follow button
  - Full article content
  - Like, comment, share buttons
  - Related articles section
  - Share sheet modal
- **Widgets Used**: SliverAppBar, CustomScrollView, CircleAvatar, OutlinedButton, ModalBottomSheet

### 5. Explore/Popular Tags Screen

- **Features**:
  - Popular tags grid
  - Latest news cards
  - Recommendation topics with images
  - "See All" navigation
- **Widgets Used**: GridView.builder, ListView, CachedNetworkImage

### 6. Search Screen

- **Features**:
  - Search input field
  - Recent searches list
  - Search history management
- **Widgets Used**: TextField, ListView, ListTile

### 7. Profile Screen

- **Features**:
  - Profile picture with edit option
  - User statistics (Posts, Followers, Following)
  - Edit profile button
  - Menu items (My Posts, My Folder, Notifications, Settings, Help, About)
  - Logout with confirmation
- **Widgets Used**: CircleAvatar, ListTile, OutlinedButton, AlertDialog

### 8. Post Creation Screen

- **Features**:
  - Cover image upload placeholder
  - Category dropdown
  - Title and content input
  - Formatting toolbar
  - Validation and publishing
- **Widgets Used**: TextField, DropdownButton, IconButton, Container

---

## 🏗 Technical Architecture

### Project Structure

```
exam/
├── lib/
│   ├── main.dart                      # App entry point
│   ├── models/
│   │   ├── news_article.dart         # Article data model
│   │   ├── category.dart             # Category model
│   │   └── user.dart                 # User model
│   ├── screens/
│   │   ├── splash_screen.dart        # Splash screen
│   │   ├── login_screen.dart         # Login screen
│   │   ├── signup_screen.dart        # Registration screen
│   │   ├── forgot_password_screen.dart # Password reset
│   │   ├── home_screen.dart          # Main feed
│   │   ├── article_detail_screen.dart # Article view
│   │   ├── popular_tags_screen.dart  # Explore screen
│   │   ├── profile_screen.dart       # User profile
│   │   ├── post_screen.dart          # Create post
│   │   └── search_screen.dart        # Search screen
│   └── utils/
│       └── sample_data.dart          # Sample data provider
├── android/                           # Android config
├── ios/                              # iOS config
├── web/                              # Web config
├── pubspec.yaml                      # Dependencies
└── README.md                         # Documentation
```

### Data Models

#### NewsArticle Model

```dart
- id: String
- title: String
- description: String
- imageUrl: String
- author: String
- authorImage: String
- publishedAt: DateTime
- category: String
- content: String
- isVideo: bool
- videoUrl: String?
- views: int
- likes: int
```

#### Category Model

```dart
- id: String
- name: String
- icon: String
- isSelected: bool
```

#### User Model

```dart
- id: String
- name: String
- email: String
- profileImage: String?
- phoneNumber: String?
```

### Dependencies & Packages

```yaml
dependencies:
  cupertino_icons: ^1.0.8 # iOS-style icons
  http: ^1.1.0 # HTTP requests
  cached_network_image: ^3.3.0 # Image caching
  video_player: ^2.8.0 # Video playback
  youtube_player_flutter: ^9.0.3 # YouTube videos
  intl: ^0.19.0 # Date formatting
  shared_preferences: ^2.2.2 # Local storage
  flutter_svg: ^2.0.9 # SVG images
  webview_flutter: ^4.4.2 # Web content
```

---

## 📚 Flutter Concepts Demonstrated

### Practical 1: Basic Widgets

- ✅ Text widget with styling
- ✅ Icon widget usage
- ✅ Image widgets (network, cached)
- ✅ Container with decoration
- ✅ Row and Column layouts
- ✅ Padding and Margin
- ✅ Stack for overlays

### Practical 2: Material Design Components

- ✅ Scaffold structure
- ✅ AppBar with actions
- ✅ BottomNavigationBar
- ✅ ElevatedButton
- ✅ OutlinedButton
- ✅ TextButton
- ✅ Card widget
- ✅ ListTile
- ✅ Chip widgets
- ✅ SnackBar for feedback

### Practical 3: Forms & Input

- ✅ Form widget
- ✅ TextFormField with validation
- ✅ TextField
- ✅ Checkbox
- ✅ DropdownButton
- ✅ Input decoration
- ✅ Obscure text for passwords
- ✅ Form controllers

### Practical 4: Navigation

- ✅ MaterialPageRoute
- ✅ Navigator.push
- ✅ Navigator.pop
- ✅ Navigator.pushReplacement
- ✅ Route transitions
- ✅ Named routes capability
- ✅ Bottom navigation

### Practical 5: Lists & Grids

- ✅ ListView.builder
- ✅ GridView.builder
- ✅ Custom list items
- ✅ Horizontal lists
- ✅ RefreshIndicator
- ✅ ScrollController
- ✅ SingleChildScrollView

### Practical 6: State Management

- ✅ StatefulWidget
- ✅ StatelessWidget
- ✅ setState() usage
- ✅ State persistence
- ✅ Lifecycle methods
- ✅ Controllers (TextEditingController, AnimationController)

---

## 🎨 Design Principles Applied

### Material Design

- Consistent spacing and padding
- Elevation and shadows
- Color palette and theming
- Typography hierarchy
- Touch targets (48x48 minimum)

### User Experience

- Clear navigation paths
- Visual feedback on interactions
- Loading states with placeholders
- Error handling
- Confirmation dialogs for destructive actions

### Accessibility

- Readable text sizes
- Sufficient color contrast
- Icon labels
- Touch-friendly buttons

---

## 🚀 Running the Application

### Prerequisites

- Flutter SDK 3.10.8+
- Dart SDK
- Android Studio or VS Code
- Emulator or physical device

### Commands

1. **Install dependencies**:

   ```bash
   flutter pub get
   ```

2. **Run the app**:

   ```bash
   flutter run
   ```

3. **Build release APK**:

   ```bash
   flutter build apk --release
   ```

4. **Check for issues**:
   ```bash
   flutter analyze
   flutter doctor
   ```

---

## 📊 App Flow Diagram

```
Splash Screen (3s)
    ↓
Login Screen ←→ Sign Up Screen
    ↓                ↓
    ↓          Forgot Password
    ↓
Home Screen (Bottom Nav)
    ├── Home Tab (News Feed)
    │   ├── Category Filter
    │   ├── News Cards
    │   │   └→ Article Detail
    │   │       ├── Like/Comment/Share
    │   │       └── Related Articles
    │   └── Search
    │       └→ Search Results
    ├── Explore Tab
    │   ├── Popular Tags
    │   ├── Latest News
    │   └── Recommendations
    ├── Saved Tab
    │   └── Bookmarked Articles
    └── Profile Tab
        ├── Profile Info
        ├── Statistics
        ├── Menu Items
        └── Logout
```

---

## 📈 Features Summary

| Feature             | Status | Screen          |
| ------------------- | ------ | --------------- |
| Splash Screen       | ✅     | Splash          |
| User Authentication | ✅     | Login/SignUp    |
| Password Reset      | ✅     | Forgot Password |
| News Feed           | ✅     | Home            |
| Category Filtering  | ✅     | Home            |
| Article Details     | ✅     | Article Detail  |
| Search              | ✅     | Search          |
| Bookmarks           | ✅     | Home/Saved      |
| User Profile        | ✅     | Profile         |
| Post Creation       | ✅     | Post            |
| Share Functionality | ✅     | Article Detail  |
| Pull to Refresh     | ✅     | Home            |
| Bottom Navigation   | ✅     | Home            |

---

## 🎓 Learning Outcomes

This project demonstrates proficiency in:

1. **Flutter Fundamentals**
   - Widget tree composition
   - State management
   - Layout building

2. **UI/UX Development**
   - Responsive design
   - Material Design implementation
   - User interaction handling

3. **Navigation**
   - Route management
   - Screen transitions
   - Navigation patterns

4. **Data Handling**
   - Model creation
   - Data providers
   - State updates

5. **Forms & Validation**
   - Input handling
   - Validation logic
   - Error feedback

6. **Lists & Scrolling**
   - Dynamic lists
   - Grid layouts
   - Performance optimization

---

## 📝 Notes for Instructor

- All screens are fully functional with sample data
- Navigation flows work correctly
- Forms include proper validation
- UI follows Material Design guidelines
- Code is well-organized and commented
- Project structure is clean and maintainable
- All required widgets from Practicals 1-6 are demonstrated

---

## 🔗 References

- Flutter Documentation: https://docs.flutter.dev/
- Material Design: https://material.io/design
- Flutter News Toolkit: https://flutter.dev/news-toolkit
- Dart Language: https://dart.dev/

---

**Project Completed**: February 6, 2026  
**Total Screens**: 10+  
**Total Files Created**: 15+  
**Lines of Code**: 2500+

---

## ✅ Submission Checklist

- [x] All screens implemented
- [x] Navigation working
- [x] Forms with validation
- [x] Category filtering
- [x] Article previews
- [x] Responsive design
- [x] README documentation
- [x] Code comments
- [x] No errors
- [x] Builds successfully

---

**End of Documentation**

_For questions or clarifications, please refer to the README.md file or the inline code comments._
