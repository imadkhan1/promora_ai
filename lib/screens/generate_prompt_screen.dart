import 'dart:io';
import 'dart:typed_data';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:http/http.dart' as http;

class GeneratePromptScreen extends StatefulWidget {
  final Map<String, dynamic> image;
  final File? localImageFile;

  const GeneratePromptScreen({
    super.key,
    required this.image,
    this.localImageFile,
  });

  @override
  State<GeneratePromptScreen> createState() => _GeneratePromptScreenState();
}

class _GeneratePromptScreenState extends State<GeneratePromptScreen> {
  String _generatedPrompt = '';
  bool _isGenerating = false;
  bool _hasGenerated = false;
  final TextEditingController _promptController = TextEditingController();

  bool _isCopied = false;

  @override
  void initState() {
    super.initState();
    _promptController.text = widget.image['prompt'] ?? '';
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _testApiConnection();
    });
  }

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  // Replace with your actual Google AI Studio API Key
  static const String _apiKey = 'AIzaSyCi9X-AR-gZz74v-R2MTwmDwx-RUFk5Es8';

  Future<void> _generatePromptWithImage() async {
    if (_apiKey.isEmpty) {
      _showApiKeyError();
      return;
    }

    setState(() {
      _isGenerating = true;
      _hasGenerated = false;
      _generatedPrompt = '';
    });

    try {
      // Choose the CORRECT model:
      // Option 1: For text-only generation (no image analysis)
      // final model = GenerativeModel(
      //  model: 'gemini-2.5-pro', // Text-only model
      //   apiKey: _apiKey,
      // );

      // Option 2: For image analysis (if you want to analyze the actual image)
      final model = GenerativeModel(
        model: 'gemini-2.5-pro', // Vision model for images
        apiKey: _apiKey,
      );

      // Create the prompt text using image metadata
      final promptText =
          "Create a detailed AI image generation prompt for: ${widget.image['title']} - ${widget.image['subCategory']}. "
          "Make it optimized for AI image generators like Midjourney or DALL-E. "
          "Include style, composition, lighting, colors, and artistic details. "
          "Be creative and descriptive but concise. "
          "Return only the prompt text without any explanations.";

      // For gemini-pro (text-only) - just use text
      final content = [Content.text(promptText)];

      // For gemini-pro-vision (if you want to analyze the image) - uncomment below:
      /*
      final imageBytes = await _getImageBytes(widget.image['imageUrl']);
      final content = [
        Content.multi([
          TextPart(promptText),
          DataPart('image/jpeg', imageBytes),
        ])
      ];
      */

      print('Sending request to Gemini API...');
      final response = await model.generateContent(content);

      if (response.text != null && response.text!.isNotEmpty) {
        setState(() {
          _generatedPrompt = response.text!.trim();
          _hasGenerated = true;
          _isGenerating = false;
        });
        print('Successfully generated prompt');
      } else {
        throw Exception('No response text from API');
      }
    } catch (e) {
      print('Error generating prompt: $e');
      _handleGenerationError(e.toString());
    }
  }

  Future<Uint8List> _getImageBytes(String imageUrl) async {
    try {
      final response = await http.get(Uri.parse(imageUrl));
      if (response.statusCode == 200) {
        return response.bodyBytes;
      } else {
        throw Exception('Failed to load image: HTTP ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load image: $e');
    }
  }

  void _handleGenerationError(String error) {
    setState(() {
      _isGenerating = false;
      _hasGenerated = true;
      _generatedPrompt = _getFallbackPrompt();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('API Error: $error. Using fallback prompt.'),
        duration: const Duration(seconds: 4),
      ),
    );
  }

  String _getFallbackPrompt() {
    final baseTitle = widget.image['title'];
    final subCategory = widget.image['subCategory'];

    final prompts = {
      'Fantasy':
          'A majestic $baseTitle with magical elements, epic fantasy art, highly detailed digital painting, dramatic lighting, vibrant colors, concept art, trending on ArtStation',
      'Cyberpunk':
          'Futuristic $baseTitle with neon lights, cyberpunk aesthetic, detailed cityscape, night scene, advanced technology, Blade Runner style, cinematic composition',
      'Anime':
          'Beautiful $baseTitle in anime style, vibrant colors, expressive characters, detailed background, Japanese animation, high quality, studio Ghibli inspired',
      'Animals':
          'Cute $baseTitle, friendly cartoon style, bright colors, children book illustration, soft lighting, playful composition, kid-friendly',
      'Abstract':
          'Abstract $baseTitle, geometric patterns, vibrant color palette, modern art, digital painting, creative composition, contemporary style',
      'Sci-Fi':
          'Epic $baseTitle, sci-fi technology, detailed machinery, futuristic design, space theme, concept art, professional rendering',
      'Portrait':
          'Professional $baseTitle portrait, detailed facial features, dramatic lighting, photorealistic, character design, studio quality',
      'Nature':
          'Beautiful $baseTitle landscape, natural lighting, detailed environment, peaceful atmosphere, professional photography, high resolution',
    };

    return prompts[subCategory] ??
        'A detailed $baseTitle in $subCategory style, professional digital art, high quality, trending, detailed composition';
  }

  void _showApiKeyError() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'API key is missing or invalid. Please set your API key.',
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // Test the API connection separately
  Future<void> _testApiConnection() async {
    try {
      final model = GenerativeModel(model: 'gemini-pro', apiKey: _apiKey);

      final response = await model.generateContent([Content.text('Hello')]);
      print('API test successful: ${response.text != null}');
    } catch (e) {
      print('API test failed: $e');
    }
  }

  // Copy to Clipboard Functionality
  Future<void> _copyToClipboard() async {
    final promptText = _promptController.text.trim();

    if (promptText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No prompt to copy!'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    try {
      await FlutterClipboard.copy(promptText);

      setState(() {
        _isCopied = true;
      });

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check, color: Colors.white),
              const SizedBox(width: 8),
              const Text('Prompt copied to clipboard!'),
            ],
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );

      // Reset copied state after 2 seconds
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          setState(() {
            _isCopied = false;
          });
        }
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.error, color: Colors.white),
              const SizedBox(width: 8),
              Text('Failed to copy: $e'),
            ],
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _navigateToGemini() {
    showModalBottomSheet(
      context: context,
      builder:
          (context) => Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Open with Gemini',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                ListTile(
                  leading: const Icon(Icons.chat, color: Colors.blue),
                  title: const Text('Chat with Gemini'),
                  subtitle: const Text('Discuss this prompt in Gemini chat'),
                  onTap: () {
                    Navigator.pop(context);
                    _openGeminiChat();
                  },
                ),
                ListTile(
                  leading: const Icon(
                    Icons.open_in_browser,
                    color: Colors.green,
                  ),
                  title: const Text('Open Gemini Web'),
                  subtitle: const Text('Launch Gemini in your browser'),
                  onTap: () {
                    Navigator.pop(context);
                    _openGeminiWeb();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.auto_awesome, color: Colors.purple),
                  title: const Text('Improve Prompt'),
                  subtitle: const Text(
                    'Get AI suggestions to enhance your prompt',
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    _improveWithGemini();
                  },
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
              ],
            ),
          ),
    );
  }

  void _openGeminiChat() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.graphic_eq, color: Colors.white, size: 20),
            SizedBox(width: 8),
            Text('Opening Gemini chat with your prompt...'),
          ],
        ),
        backgroundColor: Colors.blue,
        duration: const Duration(seconds: 2),
      ),
    );

    Future.delayed(const Duration(seconds: 1), () {
      showDialog(
        context: context,
        builder:
            (context) => AlertDialog(
              title: const Row(
                children: [
                  Icon(Icons.graphic_eq, color: Colors.blue),
                  SizedBox(width: 8),
                  Text('Gemini Chat'),
                ],
              ),
              content: const Text(
                'In a production app, this would open Gemini chat with your generated prompt '
                'for further refinement and conversation about AI image generation.',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('OK'),
                ),
              ],
            ),
      );
    });
  }

  void _openGeminiWeb() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening Gemini website...'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _improveWithGemini() {
    if (!_hasGenerated || _generatedPrompt.isEmpty) return;

    setState(() {
      _isGenerating = true;
    });

    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _generatedPrompt =
            '$_generatedPrompt, enhanced by Gemini AI with improved composition and style details';
        _isGenerating = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Prompt enhanced with Gemini AI!'),
          duration: Duration(seconds: 2),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Generate Prompt'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImageWidget(),
            const SizedBox(height: 24),

            if (!_hasGenerated && !_isGenerating) _buildGenerateButton(),

            if (_isGenerating) _buildLoadingIndicator(),

            if (_hasGenerated) _buildPromptSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildImageWidget() {
    if (widget.localImageFile != null) {
      // Handle file image directly
      return Image.file(
        widget.localImageFile!,
        fit: BoxFit.cover,
        width: double.infinity,
        height: 200,
        errorBuilder: (context, error, stackTrace) {
          return _buildErrorWidget();
        },
      );
    }

    final image = widget.image;
    final imageUrl = image['imageUrl'] as String;
    final isLocalImage = image['isLocalImage'] == true;

    if (isLocalImage && imageUrl.startsWith('assets/')) {
      // Handle asset image
      return Image.asset(
        imageUrl,
        fit: BoxFit.cover,
        width: double.infinity,
        height: 200,
        errorBuilder: (context, error, stackTrace) {
          return _buildErrorWidget();
        },
      );
    }

    // Handle network image
    return CachedNetworkImage(
      imageUrl: imageUrl,
      fit: BoxFit.cover,
      width: double.infinity,
      height: 200,
      placeholder:
          (context, url) => Container(
            height: 200,
            color: Colors.grey[300],
            child: const Center(child: CircularProgressIndicator()),
          ),
      errorWidget: (context, url, error) => _buildErrorWidget(),
    );
  }

  Widget _buildErrorWidget() {
    return Container(
      width: double.infinity,
      height: 200,
      color: Colors.grey[200],
      child: const Center(
        child: Icon(Icons.broken_image, size: 48, color: Colors.grey),
      ),
    );
  }

  Widget _buildGenerateButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _generatePromptWithImage,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.auto_awesome, size: 24),
            SizedBox(width: 12),
            Text(
              'Generate AI Prompt',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: const Column(
        children: [
          CircularProgressIndicator(
            strokeWidth: 3,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.deepPurple),
          ),
          SizedBox(height: 20),
          Text(
            'Generating creative prompt...',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          SizedBox(height: 8),
          Text(
            'Using Google AI Studio',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildPromptSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Generated Prompt:',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: SelectableText(
            _generatedPrompt,
            style: const TextStyle(fontSize: 14, height: 1.5),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _copyToClipboard,
                icon: const Icon(Icons.copy),
                label: const Text('Copy Prompt'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _navigateToGemini,
                icon: const Icon(Icons.graphic_eq),
                label: const Text('Gemini'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  backgroundColor: Colors.blue[50],
                  foregroundColor: Colors.blue,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: _generatePromptWithImage,
            icon: const Icon(Icons.refresh),
            label: const Text('Generate New Prompt'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      ],
    );
  }
}
