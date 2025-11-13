# 🌟 Thirukkural App - Ancient Wisdom Meets Gen Z

A modern, feature-rich Flutter app that brings the timeless wisdom of Thirukkural to Gen Z through engaging content formats like news blogs, short-form reels, memes, and social features.

## ✨ Key Features

### 📰 **Thirukkural in the News**
Weekly mini-blogs connecting ancient Kurals to trending news topics and social issues. Learn how 2000-year-old wisdom applies to modern challenges like climate activism, digital relationships, and more.

### 🎥 **Reel Mode**
15-second vertical video format with:
- Animated Tamil text
- Lofi background music
- Themed series (Motivation Monday, Love Friday)
- Swipeable interface
- Social engagement (likes, comments, shares)

### 🎨 **Meme Studio**
Create and share viral memes:
- Choose any Kural
- Add funny captions and emojis
- Select from colorful templates
- Auto-credit Thiruvalluvar
- Community meme gallery

### 💬 **Social Features**
- Direct messaging between users
- Like, comment, and share on all content
- Community engagement
- User profiles

### 📊 **Stats & Tracking**
- Time spent tracking
- Activity calendar
- Achievement badges
- Progress visualization
- Daily streak system

### 🌍 **Multi-Language Support**
- English
- Hindi (हिंदी)
- Kannada (ಕನ್ನಡ)
- Tamil (தமிழ்)

### 🎨 **Beautiful UI**
- Dark/Light themes
- Golden accent (#D4AF37)
- Smooth animations
- Modern card-based design
- Gradient backgrounds

## 📱 App Structure

### Main Screens
1. **Home** - Quick access to News, Reels, Memes, and Daily Kural
2. **Search** - Find Kurals by category or keyword
3. **Calendar** - Daily Kural with activity tracking
4. **Profile** - Settings, stats, messages, and preferences

### Content Screens
- **Kural Detail** - Full translations with like/comment/share
- **News Blog** - Weekly contextual articles
- **Reel Player** - Vertical video experience
- **Meme Studio** - Create and browse memes
- **Messages** - Direct chat with users
- **Stats Dashboard** - Personal analytics

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Android SDK / iOS SDK

### Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/thirukural_app.git
cd thirukural_app
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:
    sdk: flutter
  cupertino_icons: ^1.0.2
  intl: any
  table_calendar: ^3.0.9
  screenshot: ^3.0.0
  path_provider: ^2.1.1
  share_plus: ^10.0.0
```

## 🎯 Target Audience

- **Gen Z users** (13-25 years)
- Tamil culture enthusiasts
- Philosophy learners
- Social media content creators
- Anyone interested in ancient wisdom

## 💡 Educational Value

- Ancient wisdom in modern context
- Relatable examples for young audiences
- Multiple learning formats
- Cultural preservation
- Language learning support

## 🎨 Design Philosophy

- **Gen Z Friendly** - Modern, engaging interface
- **Viral Potential** - Shareable content formats
- **Educational** - Learn while having fun
- **Social** - Community-driven engagement
- **Accessible** - Multi-language support

## 📈 Features Breakdown

### Engagement Features
- ❤️ Like system
- 💬 Comments
- 🔄 Share functionality
- 📱 Direct messaging
- 🏆 Achievements
- 📊 Statistics
- 📅 Daily streaks

### Content Types
- 📖 Traditional Kurals (1330 total)
- 📰 News context blogs
- 🎥 Short-form reels
- 🎨 User-generated memes
- 📅 Daily Kural calendar

### Personalization
- 🌓 Theme selection
- 🌍 Language preferences
- ⭐ Favorites
- 👤 User profiles
- 🎨 Custom meme creation

## 🔮 Future Enhancements

- [ ] Video recording for reels
- [ ] AI-powered recommendations
- [ ] User profiles with followers
- [ ] Trending section
- [ ] Push notifications
- [ ] Offline mode
- [ ] Audio pronunciations
- [ ] Quiz games
- [ ] Leaderboards
- [ ] More languages

## 📝 Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── kural.dart
│   ├── news_blog.dart
│   ├── reel.dart
│   ├── meme.dart
│   ├── message.dart
│   ├── comment.dart
│   └── user_stats.dart
├── screens/                  # UI screens
│   ├── splash_screen.dart
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   ├── main_screen.dart
│   ├── kural_detail_screen.dart
│   ├── news_blog_screen.dart
│   ├── news_detail_screen.dart
│   ├── reel_screen.dart
│   ├── meme_studio_screen.dart
│   ├── meme_creator_screen.dart
│   ├── messages_screen.dart
│   ├── chat_screen.dart
│   └── stats_screen.dart
├── widgets/                  # Reusable widgets
│   └── kural_card.dart
└── utils/                    # Utilities
    └── app_localizations.dart
```

## 🎯 How to Use

### Access News Blog
1. Tap "📰 News" card on Home screen
2. Browse weekly blog posts
3. Like, comment, and share

### Watch Reels
1. Tap "🎥 Reels" card on Home screen
2. Swipe up/down to navigate
3. Interact with likes and comments

### Create Memes
1. Tap "🎨 Memes" card on Home screen
2. Tap "Create Meme" button
3. Select Kural, add caption, choose template
4. Share with community

### View Stats
1. Go to Profile tab
2. Tap "Stats & Calendar"
3. Track your progress and achievements

### Send Messages
1. Go to Profile tab
2. Tap "Messages"
3. Chat with other users

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- Thiruvalluvar for the timeless wisdom
- Flutter team for the amazing framework
- All contributors and users

## 📞 Contact

For questions or feedback, please open an issue on GitHub.

---

Made with ❤️ for preserving and modernizing Tamil culture
