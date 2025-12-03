import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class ShareService {
  static final ShareService _instance = ShareService._internal();
  factory ShareService() => _instance;
  ShareService._internal();

  // Share app with friends
  Future<void> shareApp() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final appName = packageInfo.appName;
      final packageName = packageInfo.packageName;
      
      final shareText = '''
🚀 Check out $appName - Your AI Prompt Generator!

$appName helps you create amazing AI prompts for image generation. With features like:

✨ Browse AI-generated prompts
✨ Add your own images
✨ Generate prompts from any image
✨ Favorite your best prompts

Download now and start creating! 📱

#AI #PromptGenerator #CreativeAI
''';

      await Share.share(
        shareText,
        subject: 'Check out $appName - AI Prompt Generator',
      );
    } catch (e) {
      throw Exception('Failed to share app: $e');
    }
  }

  // Share specific prompt
  Future<void> sharePrompt(String prompt, {String? imageTitle}) async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final appName = packageInfo.appName;
      
      String shareText = '🎨 AI Generated Prompt';
      
      if (imageTitle != null) {
        shareText += ' for "$imageTitle"';
      }
      
      shareText += '''

$prompt

---
Generated using $appName - Your AI Prompt Generator 📱

#AIPrompt #AIArt #CreativeAI
''';

      await Share.share(
        shareText,
        subject: imageTitle != null ? 
          'AI Prompt for $imageTitle' : 
          'AI Generated Prompt',
      );
    } catch (e) {
      throw Exception('Failed to share prompt: $e');
    }
  }

  // Share app on specific platforms
  Future<void> shareOnWhatsApp() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final appName = packageInfo.appName;
      
      final message = '''
Check out $appName - Your AI Prompt Generator! 🚀

Download now and start creating amazing AI art prompts! 📱

#AI #PromptGenerator''';

      final url = 'whatsapp://send?text=${Uri.encodeComponent(message)}';
      
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        await shareApp(); // Fallback to regular share
      }
    } catch (e) {
      await shareApp(); // Fallback to regular share
    }
  }

  Future<void> shareOnTelegram() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final appName = packageInfo.appName;
      
      final message = '''
Check out $appName - Your AI Prompt Generator! 🚀

Download now and start creating amazing AI art prompts! 📱

#AI #PromptGenerator''';

      final url = 'https://t.me/share/url?url=&text=${Uri.encodeComponent(message)}';
      
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        await shareApp(); // Fallback to regular share
      }
    } catch (e) {
      await shareApp(); // Fallback to regular share
    }
  }

  // Rate app (opens store)
  Future<void> rateApp() async {
    try {
      // For Android - replace with your app's package name
      const androidUrl = 'https://play.google.com/store/apps/details?id=com.example.promora_ai';
      
      // For iOS - replace with your app's App Store ID
      const iosUrl = 'https://apps.apple.com/app/idYOUR_APP_ID_HERE';
      
      final url = Uri.parse(androidUrl); // You can add platform detection here
      
      if (await canLaunchUrl(url)) {
        await launchUrl(url);
      } else {
        throw Exception('Could not launch app store');
      }
    } catch (e) {
      throw Exception('Failed to open app store: $e');
    }
  }

  // Invite friends via message
  Future<void> inviteViaSMS() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final appName = packageInfo.appName;
      
      final message = '''
Hey! Check out $appName - an amazing AI Prompt Generator app! 

It helps you create stunning AI art prompts. You should try it out! 📱

#AI #Art #PromptGenerator''';

      final url = 'sms:?body=${Uri.encodeComponent(message)}';
      
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        await shareApp(); // Fallback to regular share
      }
    } catch (e) {
      await shareApp(); // Fallback to regular share
    }
  }
}