# Promora AI 🚀

**Create Amazing AI Prompts** - Your AI Prompt Generator for Stunning Image Creation

![Version](https://img.shields.io/badge/version-1.0.0-blue)
![Flutter](https://img.shields.io/badge/Flutter-3.7.2%2B-blue)
![Dart](https://img.shields.io/badge/Dart-3.7.2%2B-blue)
![License](https://img.shields.io/badge/license-MIT-green)
![Platform](https://img.shields.io/badge/platform-Android%20|%20iOS-lightgrey)

---

## 📱 Overview

**Promora AI** is an innovative Flutter application that empowers users to create, browse, and generate stunning prompts for AI art generation. Whether you're a creative professional, artist, or hobbyist, Promora AI makes it easy to unlock your creative potential with artificial intelligence.

Transform your images into detailed AI art prompts using Google's Generative AI (Gemini), manage your favorite prompts, and share them across multiple platforms.

---

## ✨ Key Features

### 🎨 Core Features

- **Browse AI Prompts** - Explore a curated collection of pre-made AI-generated prompts organized by categories
- **Image-Based Generation** - Generate detailed prompts directly from your photos using Google Gemini AI
- **Prompt Customization** - Edit and refine generated prompts to match your creative vision
- **Favorite Management** - Bookmark and organize your best prompts for easy access
- **Copy to Clipboard** - One-tap copying for quick integration with AI art tools

### 📤 Sharing & Social

- **Multi-Platform Sharing** - Share prompts via WhatsApp, Telegram, Email, SMS, and more
- **App Sharing** - Invite friends to discover Promora AI
- **Social Integration** - Rate and review the app

### 📸 Image Management

- **Local Image Support** - Use photos from your device
- **Camera Integration** - Capture new photos directly in-app
- **Gallery Access** - Browse and select images from your device gallery

### 🎯 Additional Features

- **Beautiful Splash Screen** - Modern app loading experience
- **Category Filtering** - Filter prompts by style and category
- **Responsive Design** - Optimized for all screen sizes
- **Material Design 3** - Modern, accessible UI components

---

## 🛠️ Technical Stack

### Framework & Language

- **Flutter** 3.7.2+
- **Dart** 3.7.2+
- **Material Design 3**

### Key Dependencies

```yaml
google_generative_ai: ^0.4.7 # AI Prompt Generation
image_picker: ^1.2.1 # Image selection & camera
share_plus: ^12.0.1 # Multi-platform sharing
url_launcher: ^6.3.2 # URL and intent handling
clipboard: ^2.0.2 # Clipboard management
cached_network_image: ^3.4.1 # Image caching
package_info_plus: ^9.0.0 # App information
http: ^1.1.0 # HTTP requests
```

---

## 📁 Project Structure

```
promora_ai/
├── lib/
│   ├── main.dart                           # App entry point
│   ├── screens/
│   │   ├── splash_screen.dart              # Loading splash screen
│   │   ├── home_screen.dart                # Main home screen
│   │   ├── generate_prompt_screen.dart     # Prompt generation
│   │   └── about_screen.dart               # About & developer info
│   └── services/
│       └── share_service.dart              # Sharing functionality
├── assets/
│   └── images/                             # Pre-loaded sample images
├── android/                                # Android configuration
├── ios/                                    # iOS configuration
├── pubspec.yaml                            # Dependencies
└── analysis_options.yaml                   # Linting rules
```

---

## 🚀 Quick Start

### Prerequisites

- Flutter SDK 3.7.2 or higher
- Dart SDK 3.7.2 or higher
- Android Studio or Xcode
- Git

### Installation

1. **Clone the Repository**

   ```bash
   git clone https://github.com/imadkhan1/promora_ai.git
   cd promora_ai
   ```

2. **Install Dependencies**

   ```bash
   flutter pub get
   ```

3. **Configure Google AI API Key**

   - Get your API key from [Google AI Studio](https://makersuite.google.com/app/apikey)
   - Open `lib/screens/generate_prompt_screen.dart`
   - Replace: `static const String _apiKey = 'YOUR_API_KEY_HERE';`

4. **Run the App**
   ```bash
   flutter run
   ```

### Build for Production

**Android APK**

```bash
flutter build apk --release
```

**Android App Bundle**

```bash
flutter build appbundle --release
```

**iOS App**

```bash
flutter build ios --release
```

---

## 📖 Usage

1. **Browse Prompts** - Explore curated AI-generated prompts
2. **Generate from Image** - Create prompts from your own photos
3. **Customize** - Edit prompts to match your style
4. **Copy & Share** - Share across WhatsApp, Telegram, Email, and more

---

## 🤖 AI Integration

Uses Google's Generative AI (Gemini) for intelligent prompt generation:

- **Model**: gemini-2.5-pro
- **Features**: Context-aware, style-optimized prompts
- **Fallback**: Intelligent fallback if API fails

---

## 🔐 Security & Privacy

- API keys stored securely
- No user data stored on servers
- Images processed locally
- HTTPS encrypted communications

---

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/YourFeature`
3. Commit changes: `git commit -m 'Add YourFeature'`
4. Push: `git push origin feature/YourFeature`
5. Open a Pull Request

---

## 📊 Project Stats

- **Lines of Code**: 2000+
- **Flutter Files**: 8+
- **Dependencies**: 9
- **Platforms**: Android, iOS

---

## 📜 License

MIT License © 2024 [Imad Khan](https://github.com/imadkhan1)

---

## 👨‍💻 Developer

**Imad Khan**

- GitHub: [@imadkhan1](https://github.com/imadkhan1)
- Email: contact@example.com

---

## 📚 Documentation

- **[Full Documentation](README_DETAILED.md)** - Comprehensive guide, API docs, troubleshooting
- **[Flutter Docs](https://flutter.dev)** - Official Flutter documentation
- **[Material Design 3](https://m3.material.io)** - Design guidelines

---

## 💡 Tips for Best Results

1. Use clear, high-quality images
2. Provide descriptive image titles
3. Experiment with different categories
4. Refine prompts with your preferences

---

## 📞 Support

- **Report Bugs**: [GitHub Issues](https://github.com/imadkhan1/promora_ai/issues)
- **Request Features**: [GitHub Issues](https://github.com/imadkhan1/promora_ai/issues)

---

**Happy Prompt Creating! 🎨✨**
