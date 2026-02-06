# NewsWatch - Flutter News Application

A comprehensive Flutter news application featuring multiple screens, responsive design, and modern UI components.

## 📱 Application Features

### 1. **Splash Screen**

- Animated NewsWatch logo with fade-in effect
- Auto-navigation to login screen after 3 seconds
- Modern gradient background

### 2. **Authentication System**

- **Login Screen**: Email/password authentication with "Remember Me" option
- **Sign Up Screen**: Registration with account type selection (Media Reporter/Visitor)
- **Forgot Password**: Password reset functionality with email verification
- Social login options (Google, Facebook, Apple, Email)

### 3. **Home Screen & News Feed**

- Dynamic category filtering (World, Politics, Business, Technology, Sports, etc.)
- News cards with:
  - Article thumbnails and video indicators
  - Author information with profile pictures
  - Publication date and time
  - View count and like statistics
  - Category badges
  - Bookmark functionality
- Pull-to-refresh functionality
- BREAKING and LIVE news badges

### 4. **Article Detail Screen**

- Full-screen header image with gradient overlay
- Article content with formatted text
- Author profile with follow button
- Like, Comment, and Share functionality
- Related articles section
- Share sheet with multiple options (Message, Link, Facebook, Email)

### 5. **Popular Tags / Explore Screen**

- Popular topics grid with icon representations
- Latest news section
- Recommendation topics with image backgrounds
- "See All" navigation for expanded views

### 6. **Search Functionality**

- Real-time search with suggestions
- Recent searches history
- Quick search access from home screen

### 7. **Profile Screen**

- User profile information display
- Profile picture with camera overlay for editing
- Statistics display (Posts, Followers, Following)
- Menu items for:
  - My Posts
  - My Folder (Saved articles)
  - Notifications
  - Settings
  - Help & Support
  - About
- Logout functionality with confirmation dialog

### 8. **Post Creation Screen**

- Add cover image functionality
- Category selection dropdown
- Title and content input fields
- Rich text formatting toolbar (Bold, Italic, Underline, Lists, Quotes, Links)
- Post publishing with validation

### 9. **Bottom Navigation**

- Home (News Feed)
- Explore (Popular Tags)
- Saved (Bookmarked articles)
- Profile

## 🎨 Design Features

- **Modern UI/UX**: Clean, intuitive interface following Material Design principles
- **Responsive Layout**: Adapts to different screen sizes
- **Color Scheme**: Professional blue theme with accents
- **Typography**: Clear, readable fonts with proper hierarchy
- **Card-based Design**: Consistent card layouts throughout the app
- **Smooth Animations**: Fade transitions and interactive elements
- **Image Handling**: Cached network images with placeholders and error handling

## 🛠 Technical Implementation

### Dependencies Used

```yaml
dependencies:
  flutter: SDK
  cupertino_icons: ^1.0.8
  http: ^1.1.0 # API requests
  cached_network_image: ^3.3.0 # Image caching
  video_player: ^2.8.0 # Video playback
  youtube_player_flutter: ^9.0.3 # YouTube integration
  intl: ^0.19.0 # Date formatting
  shared_preferences: ^2.2.2 # Local storage
  flutter_svg: ^2.0.9 # SVG support
  webview_flutter: ^4.4.2 # Web content
```

### Project Structure

```
lib/
├── main.dart                    # App entry point
├── models/
│   ├── news_article.dart       # News article data model
│   ├── category.dart           # Category model
│   └── user.dart               # User model
├── screens/
│   ├── splash_screen.dart      # Splash screen
│   ├── login_screen.dart       # Login screen
│   ├── signup_screen.dart      # Sign up screen
│   ├── forgot_password_screen.dart  # Password reset
│   ├── home_screen.dart        # Main news feed
│   ├── article_detail_screen.dart   # Article details
│   ├── popular_tags_screen.dart     # Explore/tags
│   ├── profile_screen.dart     # User profile
│   ├── post_screen.dart        # Create post
│   └── search_screen.dart      # Search functionality
└── utils/
    └── sample_data.dart        # Sample data provider
```

## 📚 Learning Components Covered

Based on Flutter Practicals 1-6, this app demonstrates:

1. **Practical 1: Basic Widgets**
   - Text, Image, Icon widgets
   - Container, Row, Column layouts
   - Padding and Margin

2. **Practical 2: Material Components**
   - AppBar, BottomNavigationBar
   - Buttons (ElevatedButton, OutlinedButton, TextButton)
   - Cards and ListTiles

3. **Practical 3: Forms and Input**
   - TextField and TextFormField
   - Form validation
   - Checkbox, Dropdown widgets

4. **Practical 4: Navigation**
   - MaterialPageRoute
   - Navigator push/pop
   - Screen transitions

5. **Practical 5: Lists and Grids**
   - ListView.builder
   - GridView
   - Custom list items

6. **Practical 6: State Management**
   - StatefulWidget
   - setState()
   - Managing app state

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.10.8 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- iOS Simulator (for Mac) or Android Emulator

### Installation Steps

1. **Clone or navigate to the project directory**

   ```bash
   cd d:\exam
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Run the application**

   ```bash
   flutter run
   ```

4. **For specific devices**

   ```bash
   # Android
   flutter run -d android

   # iOS
   flutter run -d ios

   # Web
   flutter run -d chrome
   ```

### Building for Release

**Android APK:**

```bash
flutter build apk --release
```

**iOS:**

```bash
flutter build ios --release
```

**Web:**

```bash
flutter build web --release
```

## 📱 App Screens Overview

1. **Splash Screen** → Auto-navigates to Login
2. **Login/SignUp** → Authenticates user → Home Screen
3. **Home Screen** → Shows news feed with categories
4. **Article Detail** → Full article view with interactions
5. **Explore** → Popular tags and recommendations
6. **Profile** → User settings and information

## 🎯 Key Features Implemented

✅ Splash screen with branding  
✅ Complete authentication flow  
✅ Dynamic news feed with filtering  
✅ Article detail with rich content  
✅ Search functionality  
✅ User profile management  
✅ Post creation  
✅ Social sharing  
✅ Bookmark system  
✅ Category navigation  
✅ Bottom navigation bar  
✅ Pull-to-refresh  
✅ Image caching  
✅ Responsive design

## 💡 Sample Data

The app includes sample data for:

- 6+ news articles with various categories
- 8 news categories
- Popular tags
- Recommendation topics
- User profiles

## 🔧 Customization

To customize the app:

1. **Colors**: Edit the theme in `lib/main.dart`
2. **Sample Data**: Modify `lib/utils/sample_data.dart`
3. **API Integration**: Add API calls in respective screen files
4. **Branding**: Update app name and logo in splash screen

## 📄 Project Information

- **Project Name**: NewsWatch
- **Type**: Flutter News Application
- **Developed By**: [Your Name/ID]
- **Date**: February 2026

## 📋 Submission Requirements

This project fulfills the requirements for:

- Multiple widgets and layouts
- User-friendly interface
- News application features
- Categories, headlines, article previews
- Responsive design
- Flutter News Toolkit design inspiration

## 🎓 Academic Note

This application demonstrates comprehensive Flutter development skills including:

- Widget composition
- State management
- Navigation patterns
- Form handling
- List rendering
- Network image handling
- Material Design implementation

---

**Note**: This is an educational project created for learning Flutter development. For production use, implement proper backend integration, authentication, and data persistence.
