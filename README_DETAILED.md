# Promora AI 🚀

**Create Amazing AI Prompts** - Your AI Prompt Generator for Stunning Image Creation

![Version](https://img.shields.io/badge/version-1.0.0-blue)
![Flutter](https://img.shields.io/badge/Flutter-3.7.2%2B-blue)
![License](https://img.shields.io/badge/license-MIT-green)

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

- **Multi-Platform Sharing** - Share prompts via:
  - WhatsApp
  - Telegram
  - Email
  - SMS
  - Generic share dialog
- **App Sharing** - Invite friends to discover Promora AI
- **Social Integration** - Rate and review the app

### 📸 Image Management

- **Local Image Support** - Use photos from your device
- **Camera Integration** - Capture new photos directly in-app
- **Gallery Access** - Browse and select images from your device gallery
- **Multiple Image Categories** - Pre-loaded images for inspiration

### 🎯 Additional Features

- **Splash Screen** - Beautiful, modern app loading experience
- **Category Filtering** - Filter prompts by style and category
- **Responsive Design** - Optimized for all screen sizes
- **Material Design 3** - Modern, accessible UI components
- **Dark Mode Support** - Comfortable viewing in any lighting condition

---

## 🛠️ Technical Stack

### Framework & Language

- **Flutter** 3.7.2+
- **Dart** 3.7.2+
- **Material Design 3**

### Key Dependencies

```yaml
google_generative_ai: ^0.4.7 # AI Prompt Generation
image_picker: ^1.2.1 # Image selection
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
│   ├── main.dart                 # App entry point
│   ├── screens/
│   │   ├── splash_screen.dart    # Loading splash screen
│   │   ├── home_screen.dart      # Main home screen
│   │   ├── generate_prompt_screen.dart  # Prompt generation
│   │   └── about_screen.dart     # About & developer info
│   └── services/
│       └── share_service.dart    # Sharing functionality
├── assets/
│   └── images/                   # Pre-loaded sample images
├── android/                      # Android native code
├── ios/                          # iOS native code
├── pubspec.yaml                  # Dependencies
└── analysis_options.yaml         # Linting rules
```

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.7.2 or higher
- Dart SDK 3.7.2 or higher
- Android Studio or Xcode (for mobile development)
- Internet connection (for AI API calls)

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

3. **Configure API Keys**

   - Get your Google Generative AI API key from [Google AI Studio](https://makersuite.google.com/app/apikey)
   - Add the API key to `lib/screens/generate_prompt_screen.dart`:

   ```dart
   static const String _apiKey = 'YOUR_API_KEY_HERE';
   ```

4. **Run the App**

   ```bash
   # Debug mode
   flutter run

   # Release mode (Android)
   flutter run --release

   # Release mode (iOS)
   flutter run --release -t lib/main.dart
   ```

### Build APK/App Bundle

**Android APK**

```bash
flutter build apk --release
```

**Android App Bundle**

```bash
flutter build appbundle --release
```

**iOS IPA**

```bash
flutter build ios --release
```

---

## 📖 Usage Guide

### Generating Prompts from Images

1. **Open the App** - Launch Promora AI on your device
2. **Browse or Upload** - Select from pre-made images or upload your own
3. **Generate Prompt** - Tap the "Generate Prompt" button
4. **Customize** - Edit the generated prompt as needed
5. **Copy** - Copy to clipboard with one tap
6. **Share** - Share across your favorite platforms

### Managing Favorites

- **Mark as Favorite** - Tap the star icon on any prompt
- **View Favorites** - Access via the Favorites tab
- **Remove Favorites** - Tap the star icon again to unfavorite

### Sharing Prompts

1. **Select a Prompt** - Choose any generated or pre-made prompt
2. **Tap Share** - Use the share button
3. **Choose Platform** - Select WhatsApp, Telegram, Email, SMS, or generic share
4. **Send** - Complete the share action on your chosen platform

---

## 🤖 AI Integration

### Google Generative AI (Gemini)

Promora AI uses Google's cutting-edge Generative AI to create detailed, creative prompts:

- **Model**: gemini-2.5-pro
- **Processing**: Text-based prompt generation from image metadata
- **Customization**: Uses image title, category, and sub-category for context
- **Fallback**: Includes intelligent fallback prompts if API fails

### API Features

- Real-time prompt generation
- Context-aware descriptions
- Style-specific optimizations
- Error handling with graceful fallbacks

---

## 🎨 UI/UX Design

### Design Principles

- **Modern Aesthetics** - Clean, contemporary design using Material Design 3
- **Accessibility** - WCAG compliant color contrasts and readable fonts
- **Responsive Layout** - Adapts to all screen sizes seamlessly
- **User-Centric** - Intuitive navigation and clear call-to-actions

### Color Palette

- **Primary**: Deep Purple (`Colors.deepPurple`)
- **Accent**: Blue & Green gradient
- **Background**: Light gray tones
- **Text**: High contrast dark text

---

## 🔧 Configuration

### Android Configuration

Located in `android/app/build.gradle.kts`:

- Minimum SDK: 21
- Target SDK: Latest (34+)
- Gradle: Latest version

### iOS Configuration

Located in `ios/Podfile`:

- Minimum Deployment Target: 12.0+
- Swift Version: 5.0+

---

## 🐛 Troubleshooting

### Common Issues

**Issue**: API Key Error

- **Solution**: Verify your Google AI API key is correctly set and has quota available

**Issue**: Image Loading Fails

- **Solution**: Check internet connection and ensure image URL is accessible

**Issue**: Share Not Working

- **Solution**: Ensure required apps (WhatsApp, Telegram) are installed on device

**Issue**: Permission Errors

- **Solution**: Grant camera and gallery permissions in app settings

### Debug Mode

Enable debug logging:

```dart
// In generate_prompt_screen.dart
print('API test successful: ${response.text != null}');
```

---

## 📊 Performance Metrics

- **Load Time**: ~2 seconds splash screen
- **Prompt Generation**: 2-5 seconds (depends on API)
- **Memory Usage**: Optimized with image caching
- **Battery Impact**: Minimal with efficient processing

---

## 🔐 Security & Privacy

- **API Key Security**: Store sensitive keys in environment variables (recommended for production)
- **Data Privacy**: No user data is stored or transmitted beyond API calls
- **Image Privacy**: Images are processed locally and not stored on servers
- **HTTPS**: All external communications use encrypted connections

---

## 📝 API Documentation

### GeneratePromptScreen API

```dart
// Test API connection
Future<void> _testApiConnection() async

// Generate prompt from image
Future<void> _generatePromptWithImage() async

// Copy prompt to clipboard
Future<void> _copyToClipboard() async

// Get image bytes from URL
Future<Uint8List> _getImageBytes(String imageUrl) async
```

### ShareService API

```dart
// Share app
Future<void> shareApp() async

// Share specific prompt
Future<void> sharePrompt(String prompt, {String? imageTitle}) async

// Share on platforms
Future<void> shareOnWhatsApp() async
Future<void> shareOnTelegram() async
Future<void> inviteViaSMS() async
Future<void> rateApp() async
```

---

## 🤝 Contributing

We welcome contributions! Here's how you can help:

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/AmazingFeature`)
3. **Commit** your changes (`git commit -m 'Add some AmazingFeature'`)
4. **Push** to the branch (`git push origin feature/AmazingFeature`)
5. **Open** a Pull Request

### Development Guidelines

- Follow Dart style guide
- Write meaningful commit messages
- Test on both Android and iOS
- Update documentation for new features

---

## 📦 Dependencies License

All dependencies are open-source and licensed under permissive licenses (Apache 2.0, MIT, BSD). See `pubspec.yaml` for full details.

---

## 📞 Support & Contact

### Developer

- **Name**: Imad Khan
- **GitHub**: [@imadkhan1](https://github.com/imadkhan1)
- **Email**: contact@example.com

### Report Issues

- [GitHub Issues](https://github.com/imadkhan1/promora_ai/issues)
- Include device info, Flutter version, and reproduction steps

### Feature Requests

- Submit via GitHub Issues with label `enhancement`
- Describe use case and expected behavior

---

## 📜 License

This project is licensed under the MIT License - see the LICENSE file for details.

```
MIT License

Copyright (c) 2024 Imad Khan

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.
```

---

## 🙏 Acknowledgments

- **Google Generative AI** for powering the prompt generation
- **Flutter Team** for the amazing framework
- **Community Contributors** for feedback and support
- **Open Source Community** for all the libraries used

---

## 📈 Roadmap

### Upcoming Features

- [ ] Offline prompt library
- [ ] Prompt templates and presets
- [ ] Advanced image analysis
- [ ] Cloud sync for favorites
- [ ] Multi-language support
- [ ] Dark mode toggle
- [ ] Prompt history
- [ ] Community sharing

### Performance Improvements

- [ ] Image optimization
- [ ] Faster loading times
- [ ] Reduced app size
- [ ] Better caching

---

## 📊 Project Statistics

- **Lines of Code**: 2000+
- **Flutter Files**: 8+
- **Total Dependencies**: 9
- **Supported Platforms**: Android, iOS, Web, Windows, macOS, Linux

---

## 🎯 Version History

### v1.0.0 (Current)

- Initial release
- Core features implemented
- AI integration complete
- Multi-platform sharing
- Category system

### Future Versions

- v1.1.0 - Advanced filtering and search
- v1.2.0 - Cloud synchronization
- v2.0.0 - Community features

---

## 💡 Tips & Tricks

### Getting Better Prompts

1. Use high-quality, clear images
2. Provide descriptive image titles
3. Experiment with different categories
4. Refine generated prompts with your preferences
5. Share successful prompts for community feedback

### Performance Optimization

1. Clear app cache periodically
2. Keep Flutter and dependencies updated
3. Use release mode for testing
4. Monitor API quota usage

---

**Happy Prompt Creating! 🎨✨**

For more information, visit the [GitHub Repository](https://github.com/imadkhan1/promora_ai)
