
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:promora_ai/screens/generate_prompt_screen.dart';
import 'package:promora_ai/services/share_service.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  int _currentPage = 1;
  bool _isLoading = true;
  bool _isLoadingMore = false;
  final List<File> _selectedImages = [];
  final ImagePicker _picker = ImagePicker();

  // Enhanced sample data with proper categories and timestamps
  final List<Map<String, dynamic>> _allImages = [
   {
  'id': '1',
  'title': 'Golden Hour City Street',
  'imageUrl': 'assets/images/image1.jpg',
  'isFavorite': false,
  'category': 'All',
  'subCategory': 'Cityscape',
  'isNew': false,
  'isTrending': true,
  'isForKids': false,
  // 'createdAt' and 'views' require specific data, which I will estimate or leave as placeholders.
  'createdAt': DateTime.now().subtract(const Duration(days: 5)),
  'views': 1250,
  'prompt': 'A dramatic city street scene during golden hour, sun flare obscuring the horizon, silhouette of a person walking down the center of the street, parked cars and buildings on either side, highly saturated warm tones.',
  'isLocalImage': true,
},
   {
  'id': '2',
  'title': 'Boy and Seagulls',
  'imageUrl': 'assets/images/image2.jpg',
  'isFavorite': false,
  'category': 'All',
  'subCategory': 'People/Fine Art',
  'isNew': true,
  'isTrending': true,
  'isForKids': true,
  // 'createdAt' and 'views' require specific data, which I will estimate or leave as placeholders.
  'createdAt': DateTime.now(),
  'views': 50,
  'prompt': 'A young boy viewed from the back, walking across a desaturated, misty field towards a bright horizon, with four seagulls flying closely around him. Dramatic, moody sky with sunbeams breaking through, sepia tone photo manipulation.',
  'isLocalImage': true,
},
   {
  'id': '3',
  'title': 'Hand Holding Sparkler',
  'imageUrl': 'assets/images/image3.jpg',
  'isFavorite': false,
  'category': 'All',
  'subCategory': 'Macro/Celebration',
  'isNew': false,
  'isTrending': true,
  'isForKids': true,
  // 'createdAt' and 'views' will be estimated based on the previous entries.
  'createdAt': DateTime.now().subtract(const Duration(hours: 12)),
  'views': 800,
  'prompt': 'Close-up of a hand holding a lit sparkler in the dark, bright white sparks creating streaks of light against a black background, shallow depth of field, festive, long exposure photography.',
  'isLocalImage': true,
},
   {
  'id': '4',
  'title': 'Reaching for the Cracked Moon',
  'imageUrl': 'assets/images/image4.jpg',
  'isFavorite': false,
  'category': 'All',
  'subCategory': 'Fantasy/Surrealism',
  'isNew': true,
  'isTrending': true,
  'isForKids': false,
  // 'createdAt' and 'views' will be estimated based on the context.
  'createdAt': DateTime.now(),
  'views': 2300,
  'prompt': 'A surreal and dramatic digital art image of a person standing on a rocky outcrop, pulling on a rope tied to a massive, glowing, cracked moon against a dark, star-filled night sky, symbolizing ambition or repair.',
  'isLocalImage': true,
},
{
  'id': '5',
  'title': 'Lone Sprout in the Sand',
  'imageUrl': 'assets/images/image5.jpg',
  'isFavorite': false,
  'category': 'All',
  'subCategory': 'Nature/Macro',
  'isNew': true,
  'isTrending': true,
  'isForKids': true,
  // 'createdAt' and 'views' will be estimated based on the context.
  'createdAt': DateTime.now().subtract(const Duration(hours: 4)),
  'views': 450,
  'prompt': 'A close-up, shallow depth of field photograph of a small green plant sprout pushing through soft, light-colored sand or soil, symbolizing new life, resilience, and hope, soft natural light.',
  'isLocalImage': true,
},
{
  'id': '6',
  'title': 'River Rock Cairn',
  'imageUrl': 'assets/images/image6.jpg',
  'isFavorite': false,
  'category': 'All',
  'subCategory': 'Nature/Landscape',
  'isNew': false,
  'isTrending': true,
  'isForKids': true,
  // 'createdAt' and 'views' will be estimated based on the context.
  'createdAt': DateTime.now().subtract(const Duration(days: 1)),
  'views': 950,
  'prompt': 'A low-angle photograph of a balanced stack of river rocks (cairn) rising out of a shallow stream, surrounded by lush green hills under a bright blue, partly cloudy sky, symbolizing peace and balance.',
  'isLocalImage': true,
},
{
  'id': '7',
  'title': 'Digital Business Growth Chart',
  'imageUrl': 'assets/images/image7.jpg',
  'isFavorite': false,
  'category': 'All',
  'subCategory': 'Business/Technology',
  'isNew': true,
  'isTrending': true,
  'isForKids': false,
  // 'createdAt' and 'views' will be estimated based on the context.
  'createdAt': DateTime.now(),
  'views': 1500,
  'prompt': 'A conceptual image of a businessman holding a tablet, interacting with holographic, illuminated financial graphs, charts, and data visualizations floating above the device, symbolizing data analysis, growth, and digital transformation.',
  'isLocalImage': true,
},
{
  'id': '8',
  'title': 'Woman with Pink Lotus Flowers',
  'imageUrl': 'assets/images/image8.jpg',
  'isFavorite': false,
  'category': 'All',
  'subCategory': 'Portrait/Cultural',
  'isNew': true,
  'isTrending': true,
  'isForKids': false,
  // 'createdAt' and 'views' will be estimated based on the context.
  'createdAt': DateTime.now().subtract(const Duration(hours: 2)),
  'views': 1100,
  'prompt': 'A portrait of a young woman with long brown hair, wearing a traditional-style brown halter top and black skirt, holding a bouquet of pink lotus flowers while standing next to a woven basket on a rustic stone structure, soft focus natural background.',
  'isLocalImage': true,
},
{
  'id': '9',
  'title': 'Alpine Lake at Sunrise',
  'imageUrl': 'assets/images/image9.jpg',
  'isFavorite': true,
  'category': 'All',
  'subCategory': 'Landscape/Nature',
  'isNew': false,
  'isTrending': true,
  'isForKids': true,
  // 'createdAt' and 'views' will be estimated based on the context.
  'createdAt': DateTime.now().subtract(const Duration(days: 3)),
  'views': 5400,
  'prompt': 'Panoramic view of a vibrant turquoise alpine lake reflecting a rugged mountain range, with the peaks illuminated by the warm light of sunrise, surrounded by a dense green pine forest, high-dynamic-range nature photography.',
  'isLocalImage': true,
},
{
  'id': '10',
  'title': 'Moss-Covered Jungle Boardwalk',
  'imageUrl': 'assets/images/image10.jpg',
  'isFavorite': false,
  'category': 'All',
  'subCategory': 'Nature/Travel',
  'isNew': true,
  'isTrending': true,
  'isForKids': true,
  // 'createdAt' and 'views' will be estimated based on the context.
  'createdAt': DateTime.now().subtract(const Duration(hours: 1)),
  'views': 780,
  'prompt': 'A high-saturation photograph of a wooden boardwalk or path, covered in bright green moss and wet from moisture, leading into a dense, foggy, and lush tropical rainforest or cloud forest, with sunlight filtering through the canopy, atmospheric.',
  'isLocalImage': true,
},
{
  'id': '11',
  'title': 'Sunbeams in the Forest Canopy',
  'imageUrl': 'assets/images/image11.jpg',
  'isFavorite': false,
  'category': 'All',
  'subCategory': 'Nature/Atmospheric',
  'isNew': true,
  'isTrending': true,
  'isForKids': true,
  // 'createdAt' and 'views' will be estimated based on the context.
  'createdAt': DateTime.now().subtract(const Duration(minutes: 30)),
  'views': 620,
  'prompt': 'A dramatic photograph of sunlight rays (crepuscular rays) streaming down through the dense green leaves of a forest canopy, creating strong, vertical beams of light and shadow, highlighting dust or mist in the air, low-key lighting, ethereal mood.',
  'isLocalImage': true,
},
{
  'id': '12',
  'title': 'Hands Holding a Growing Tree',
  'imageUrl': 'assets/images/image12.jpg',
  'isFavorite': true,
  'category': 'All',
  'subCategory': 'Conceptual/Ecology',
  'isNew': true,
  'isTrending': true,
  'isForKids': true,
  // 'createdAt' and 'views' will be estimated based on the context.
  'createdAt': DateTime.now(),
  'views': 1850,
  'prompt': 'A conceptual image of cupped hands holding a small patch of grass with a miniature healthy tree growing from it, against a vibrant green and yellow background with bright sun flare and water reflection below, symbolizing environmental conservation and earth day.',
  'isLocalImage': true,
},
  ];

  // Define the bottom navigation items including image picker
  final List<BottomNavigationItem> _bottomNavItems = [
    BottomNavigationItem(
      icon: Icons.apps,
      label: 'All',
      type: NavItemType.home,
    ),
    BottomNavigationItem(
      icon: Icons.new_releases,
      label: 'New',
      type: NavItemType.newItems,
    ),
    BottomNavigationItem(
      icon: Icons.add_photo_alternate,
      label: 'Add',
      type: NavItemType.imagePicker,
    ),
    BottomNavigationItem(
      icon: Icons.trending_up,
      label: 'Trending',
      type: NavItemType.trending,
    ),
    BottomNavigationItem(
      icon: Icons.favorite,
      label: 'Favorite',
      type: NavItemType.favorite,
    ),
  ];

  List<Map<String, dynamic>> get _filteredImages {
    switch (_currentIndex) {
      case 0: // All
        return _allImages;
      
      case 1: // New
        final now = DateTime.now();
        return _allImages.where((image) {
          final createdAt = image['createdAt'] as DateTime;
          final difference = now.difference(createdAt);
          return difference.inHours <= 24;
        }).toList();
      
      case 3: // Trending
        final trending = _allImages.where((image) {
          final isTrending = image['isTrending'] as bool? ?? false;
          final views = image['views'] as int? ?? 0;
          return isTrending && views > 1000;
        }).toList();
        trending.sort((a, b) => (b['views'] as int).compareTo(a['views'] as int));
        return trending;
      
      case 4: // Favorite
        return _allImages.where((image) => (image['isFavorite'] as bool?) == true).toList();
      
      default:
        return _allImages;
    }
  }

  String get _currentCategoryDescription {
    switch (_currentIndex) {
      case 0:
        return 'All AI-generated prompts';
      case 1:
        return 'Fresh prompts added recently';
      case 3:
        return 'Most popular prompts this week';
      case 4:
        return 'Your favorite saved prompts';
      default:
        return 'AI Prompt Generator';
    }
  }

  int get _totalItemsInCategory {
    switch (_currentIndex) {
      case 0: return _allImages.length;
      case 1: return _allImages.where((image) {
        final createdAt = image['createdAt'] as DateTime;
        final difference = DateTime.now().difference(createdAt);
        return difference.inHours <= 24;
      }).length;
      case 3: return _allImages.where((image) {
        final isTrending = image['isTrending'] as bool? ?? false;
        final views = image['views'] as int? ?? 0;
        return isTrending && views > 1000;
      }).length;
      case 4: return _allImages.where((image) => (image['isFavorite'] as bool?) == true).length;
      default: return 0;
    }
  }

  @override
  void initState() {
    super.initState();
    _loadImages();
  }

  void _loadImages() {
    setState(() {
      _isLoading = true;
    });

    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isLoading = false;
      });
    });
  }

  // Image Picker Functions
  Future<void> _pickImagesFromGallery() async {
    try {
      final List<XFile>? pickedFiles = await _picker.pickMultiImage(
        imageQuality: 85,
        maxHeight: 2000,
        maxWidth: 2000,
      );
      
      if (pickedFiles != null && pickedFiles.isNotEmpty) {
        setState(() {
          _selectedImages.addAll(pickedFiles.map((file) => File(file.path)).toList());
        });
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Added ${pickedFiles.length} image${pickedFiles.length > 1 ? 's' : ''} to home screen'),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
          ),
        );
        
        setState(() {
          _currentIndex = 0;
        });
      }
    } catch (e) {
      _showErrorSnackbar('Failed to pick images: $e');
    }
  }

  Future<void> _takePhotoWithCamera() async {
    try {
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 90,
        maxHeight: 2000,
        maxWidth: 2000,
      );
      
      if (photo != null) {
        setState(() {
          _selectedImages.add(File(photo.path));
        });
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Photo captured successfully and added to home screen'),
            backgroundColor: Colors.green,
          ),
        );
        
        setState(() {
          _currentIndex = 0;
        });
      }
    } catch (e) {
      _showErrorSnackbar('Failed to capture photo: $e');
    }
  }

  void _showImageSourceDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Add Images to Home Screen',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildImageSourceOption(
                  Icons.photo_library,
                  'Gallery',
                  _pickImagesFromGallery,
                ),
                _buildImageSourceOption(
                  Icons.photo_camera,
                  'Camera',
                  _takePhotoWithCamera,
                ),
              ],
            ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.white70),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSourceOption(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
      child: Column(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: Colors.deepPurple.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.deepPurple),
            ),
            child: Icon(icon, color: Colors.deepPurple, size: 30),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  void _removeSelectedImage(int index) {
    setState(() {
      _selectedImages.removeAt(index);
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Image removed from home screen'),
        backgroundColor: Colors.orange,
      ),
    );
  }

  void _clearAllSelectedImages() {
    if (_selectedImages.isEmpty) return;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: const Text('Clear All Images?', style: TextStyle(color: Colors.white)),
        content: Text(
          'This will remove all ${_selectedImages.length} selected images from home screen.',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _selectedImages.clear();
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('All images cleared from home screen'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Clear All', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showErrorSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // Handle bottom navigation item taps
  void _onBottomNavItemTapped(int index) {
    final item = _bottomNavItems[index];
    
    if (item.type == NavItemType.imagePicker) {
      _showImageSourceDialog();
    } else {
      setState(() {
        _currentIndex = index;
      });
    }
  }

  void _toggleFavorite(String imageId) {
    setState(() {
      final image = _allImages.firstWhere((img) => img['id'] == imageId);
      final bool currentlyFavorite = image['isFavorite'] == true;
      image['isFavorite'] = !currentlyFavorite;
      
      if (image['isFavorite'] == true) {
        image['views'] = (image['views'] as int) + 10;
      }
    });
    
    final image = _allImages.firstWhere((img) => img['id'] == imageId);
    final bool isFav = image['isFavorite'] == true;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isFav 
            ? 'Added to favorites' 
            : 'Removed from favorites'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _navigateToGeneratePromptScreen(Map<String, dynamic> image) {
    setState(() {
      image['views'] = (image['views'] as int) + 1;
    });

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GeneratePromptScreen(image: image),
      ),
    );
  }

  void _navigateToGeneratePromptFromFile(File imageFile, int index) {
  final imageData = {
    'id': 'local_${DateTime.now().millisecondsSinceEpoch}_$index',
    'title': 'Your Image',
    'isFavorite': false,
    'category': 'User Upload', 
    'subCategory': 'Personal',
    'isNew': true,
    'isTrending': false,
    'isForKids': false,
    'createdAt': DateTime.now(),
    'views': 1,
    'prompt': 'Looking at this image, describe what you see and what kind of AI prompt you\'d like to generate from it...',
  };

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => GeneratePromptScreen(
        image: imageData,
        localImageFile: imageFile, // Pass the file directly
      ),
    ),
  );
}
  Widget _buildCategoryBadge(Map<String, dynamic> image) {
    Color badgeColor;
    String badgeText;
    
    if (image['isNew'] == true) {
      badgeColor = Colors.green;
      badgeText = 'NEW';
    } else if (image['isTrending'] == true) {
      badgeColor = Colors.orange;
      badgeText = 'TRENDING';
    } else if (image['isForKids'] == true) {
      badgeColor = Colors.blue;
      badgeText = 'KIDS';
    } else {
      return const SizedBox.shrink();
    }
    
    return Positioned(
      top: 8,
      left: 8,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: badgeColor,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          badgeText,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 8,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildViewsCounter(Map<String, dynamic> image) {
    return Positioned(
      bottom: 30,
      right: 8,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.7),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.visibility, size: 10, color: Colors.white),
            const SizedBox(width: 2),
            Text(
              '${image['views']}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Combined list of all images (both pre-loaded and user-selected)
  List<dynamic> get _combinedImages {
    final List<dynamic> combined = [];
    
    // Add user selected images first
    combined.addAll(_selectedImages);
    
    // Add pre-loaded images based on current filter
    combined.addAll(_filteredImages);
    
    return combined;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Promora AI',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        actions: [
          if (_selectedImages.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear_all),
              onPressed: _clearAllSelectedImages,
              tooltip: 'Clear Selected Images',
            ),
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: Colors.deepPurple[100],
              child: const Icon(
                Icons.graphic_eq,
                color: Colors.deepPurple,
                size: 20,
              ),
            ),
          ),
        ],
      ),
      drawer: _buildDrawer(),
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildBody() {
    if (_isLoading && _currentIndex != 2) {
      return _buildLoadingScreen();
    }

    return _buildHomeContent();
  }

  Widget _buildHomeContent() {
    return Column(
      children: [
        // Category Header with description
        Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                _bottomNavItems[_currentIndex].label,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _currentCategoryDescription,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                '${_combinedImages.length} items',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[500],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        
        // Empty state handling
        if (_combinedImages.isEmpty) ...[
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    _getEmptyStateIcon(),
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _getEmptyStateMessage(),
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ] else ...[
          // GridView with Load More button
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.8,
                      ),
                      itemCount: _combinedImages.length,
                      itemBuilder: (context, index) {
                        final item = _combinedImages[index];
                        if (item is File) {
                          return _buildUserImageCard(item, index);
                        } else if (item is Map<String, dynamic>) {
                          return _buildPreLoadedImageCard(item);
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                ),
                
                // Load More Button
                if (_filteredImages.isNotEmpty && _currentIndex != 4)
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: _buildLoadMoreButton(),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildUserImageCard(File imageFile, int index) {
    return GestureDetector(
      onTap: () => _navigateToGeneratePromptFromFile(imageFile, index),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          children: [
            // User's Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                imageFile,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[200],
                    child: const Icon(Icons.error),
                  );
                },
              ),
            ),
            
            // User Image Badge
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'YOURS',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            
            // Remove button for user images
            Positioned(
              top: 8,
              right: 8,
              child: GestureDetector(
                onTap: () => _removeSelectedImage(index),
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close,
                    color: Colors.red,
                    size: 16,
                  ),
                ),
              ),
            ),
            
            // Title for user image
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(12),
                    bottomRight: Radius.circular(12),
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Image',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'Tap to generate prompt',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 10,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPreLoadedImageCard(Map<String, dynamic> image) {
    final isAssetImage = image['isLocalImage'] == true && 
                        (image['imageUrl'] as String).startsWith('assets/');
    
    return GestureDetector(
      onTap: () => _navigateToGeneratePromptScreen(image),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          children: [
            // Pre-loaded Image - Handle asset images
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: isAssetImage
                  ? Image.asset(
                      image['imageUrl'],
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[200],
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.error, color: Colors.grey),
                              SizedBox(height: 4),
                              Text(
                                'Image not found',
                                style: TextStyle(fontSize: 10, color: Colors.grey),
                              ),
                            ],
                          ),
                        );
                      },
                    )
                  : CachedNetworkImage(
                      imageUrl: image['imageUrl'],
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                      placeholder: (context, url) => Container(
                        color: Colors.grey[200],
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: Colors.grey[200],
                        child: const Icon(Icons.error),
                      ),
                    ),
            ),
            
            // Category Badge
            _buildCategoryBadge(image),
            
            // Favorite icon
            Positioned(
              top: 8,
              right: 8,
              child: GestureDetector(
                onTap: () => _toggleFavorite(image['id']),
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    image['isFavorite'] == true ? Icons.favorite : Icons.favorite_border,
                    color: image['isFavorite'] == true ? Colors.red : Colors.grey,
                    size: 20,
                  ),
                ),
              ),
            ),
            
            // Views counter
            _buildViewsCounter(image),
            
            // Title and Subcategory
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(12),
                    bottomRight: Radius.circular(12),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      image['title'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      image['subCategory'],
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 10,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadMoreButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _isLoadingMore ? null : _loadMoreImages,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: _isLoadingMore
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'Load More Images',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  void _loadMoreImages() {
    if (_isLoadingMore) return;
    
    setState(() {
      _isLoadingMore = true;
    });

    // Simulate loading more images
    Future.delayed(const Duration(seconds: 2), () {
      final newImages = [
        {
          'id': '${_allImages.length + 1}',
          'title': 'Additional Image ${_allImages.length + 1}',
          'imageUrl': 'assets/images/image1.jpg',
          'isFavorite': false,
          'category': 'All',
          'subCategory': 'Additional',
          'isNew': true,
          'isTrending': false,
          'isForKids': false,
          'createdAt': DateTime.now(),
          'views': 100,
          'prompt': 'Newly generated prompt for additional image',
          'isLocalImage': true,
        },
        {
          'id': '${_allImages.length + 2}',
          'title': 'Additional Image ${_allImages.length + 2}',
          'imageUrl': 'assets/images/image2.jpg',
          'isFavorite': false,
          'category': 'All',
          'subCategory': 'Additional',
          'isNew': true,
          'isTrending': false,
          'isForKids': false,
          'createdAt': DateTime.now(),
          'views': 150,
          'prompt': 'Another newly generated prompt',
          'isLocalImage': true,
        },
      ];

      setState(() {
        _allImages.addAll(newImages);
        _isLoadingMore = false;
        _currentPage++;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Loaded 2 more images'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
    });
  }

  Widget _buildLoadingScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 60,
            height: 60,
            child: CircularProgressIndicator(
              strokeWidth: 4,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.deepPurple.shade400),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Loading Amazing Content...',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.deepPurple,
      unselectedItemColor: Colors.grey,
      onTap: _onBottomNavItemTapped,
      items: _bottomNavItems.map((item) {
        final isImagePicker = item.type == NavItemType.imagePicker;
        
        return BottomNavigationBarItem(
          icon: Stack(
            children: [
              Icon(item.icon),
              if (isImagePicker && _selectedImages.isNotEmpty)
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 14,
                      minHeight: 14,
                    ),
                    child: Text(
                      _selectedImages.length.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          label: item.label,
        );
      }).toList(),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.deepPurple.withOpacity(0.1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.deepPurple[100],
                  child: const Icon(
                    Icons.graphic_eq,
                    color: Colors.deepPurple,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Promora AI',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                const Text(
                  'Prompt Generator',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          _buildDrawerItem(Icons.home, 'Home', () {
            Navigator.pop(context);
            setState(() => _currentIndex = 0);
          }),
          _buildDrawerItem(Icons.fiber_new, 'New', () {
            Navigator.pop(context);
            setState(() => _currentIndex = 1);
          }),
          _buildDrawerItem(Icons.trending_up, 'Trending', () {
            Navigator.pop(context);
            setState(() => _currentIndex = 3);
          }),
          _buildDrawerItem(Icons.favorite, 'Favorite', () {
            Navigator.pop(context);
            setState(() => _currentIndex = 4);
          }),
          const Divider(),
          _buildDrawerItem(Icons.sticky_note_2, 'Sticker Maker', () {
            _showComingSoon(context, 'Sticker Maker');
          }),
          _buildDrawerItem(Icons.portrait, 'DP Maker', () {
            _showComingSoon(context, 'DP Maker');
          }),
          const Divider(),
          _buildDrawerItem(Icons.info, 'About', () {
            _showAboutDialog(context);
          }),
          _buildDrawerItem(Icons.share, 'Share', () {
            _shareApp();
          }),
          _buildDrawerItem(Icons.star, 'Rate', () {
            _rateApp();
          }),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(title),
      onTap: onTap,
    );
  }

  IconData _getEmptyStateIcon() {
    switch (_currentIndex) {
      case 1: return Icons.update;
      case 3: return Icons.trending_up;
      case 4: return Icons.favorite_border;
      default: return Icons.add_photo_alternate;
    }
  }

  String _getEmptyStateMessage() {
    switch (_currentIndex) {
      case 1: return 'No new prompts yet!\nCheck back later for fresh content.';
      case 3: return 'No trending prompts right now!\nThe most popular prompts will appear here.';
      case 4: return 'No favorites yet!\nTap the heart icon to save prompts you love.';
      default: return 'No images yet!\nTap the + button to add your first image.';
    }
  }

  void _showComingSoon(BuildContext context, String feature) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Coming Soon'),
        content: Text('$feature feature is coming soon!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About Promora AI'),
        content: const Text(
          'Promora AI Prompt Generator\n\n'
          'Version 1.0.0\n'
          'Create amazing AI prompts for image generation.\n\n'
          'Features:\n'
          '• Browse AI-generated prompts\n'
          '• Add your own images\n'
          '• Generate prompts from any image\n'
          '• Favorite your best prompts\n\n'
          'Developed with ❤️ using Flutter',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

 // In HomeScreen class
void _showShareOptions() {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (context) => Container(
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Share Promora AI',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          
          // Share Options Grid
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: 3,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: [
              _buildShareOption(
                Icons.share,
                'Share App',
                Colors.blue,
                () async {
                  Navigator.pop(context);
                  await _shareApp();
                },
              ),
              _buildShareOption(
                Icons.message,
                'Message',
                Colors.green,
                () async {
                  Navigator.pop(context);
                  await _inviteViaSMS();
                },
              ),
              _buildShareOption(
                Icons.chat,
                'WhatsApp',
                Colors.green,
                () async {
                  Navigator.pop(context);
                  await _shareOnWhatsApp();
                },
              ),
              _buildShareOption(
                Icons.telegram,
                'Telegram',
                Colors.blue,
                () async {
                  Navigator.pop(context);
                  await _shareOnTelegram();
                },
              ),
              _buildShareOption(
                Icons.email,
                'Email',
                Colors.red,
                () async {
                  Navigator.pop(context);
                  await _shareViaEmail();
                },
              ),
              _buildShareOption(
                Icons.star,
                'Rate App',
                Colors.orange,
                () async {
                  Navigator.pop(context);
                  await _rateApp();
                },
              ),
            ],
          ),
          
          const SizedBox(height: 20),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Colors.white70),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _buildShareOption(IconData icon, String label, Color color, VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: color),
          ),
          child: Icon(icon, color: color, size: 30),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    ),
  );
}

// Share methods
Future<void> _shareApp() async {
  try {
    final shareService = ShareService();
    await shareService.shareApp();
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Thanks for sharing Promora AI! 🚀'),
        backgroundColor: Colors.green,
      ),
    );
  } catch (e) {
    _showErrorSnackbar('Failed to share app: $e');
  }
}

Future<void> _shareOnWhatsApp() async {
  try {
    final shareService = ShareService();
    await shareService.shareOnWhatsApp();
  } catch (e) {
    _showErrorSnackbar('Failed to share on WhatsApp: $e');
  }
}

Future<void> _shareOnTelegram() async {
  try {
    final shareService = ShareService();
    await shareService.shareOnTelegram();
  } catch (e) {
    _showErrorSnackbar('Failed to share on Telegram: $e');
  }
}

Future<void> _inviteViaSMS() async {
  try {
    final shareService = ShareService();
    await shareService.inviteViaSMS();
  } catch (e) {
    _showErrorSnackbar('Failed to send invite: $e');
  }
}

Future<void> _shareViaEmail() async {
  try {
    final packageInfo = await PackageInfo.fromPlatform();
    final appName = packageInfo.appName;
    
    final subject = 'Check out $appName - AI Prompt Generator';
    final body = '''
Hi there!

I wanted to share this amazing app with you - $appName! 🚀

It's an AI Prompt Generator that helps you create stunning prompts for AI art generation. Some great features:

✨ Browse pre-made AI prompts
✨ Generate prompts from your own images
✨ Save your favorite prompts
✨ Easy sharing and copying

I think you'd really enjoy using it for your creative projects!

Download it now and let me know what you think! 📱

Best regards,
${packageInfo.appName} User
''';

    final url = 'mailto:?subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent(body)}';
    
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      await _shareApp(); // Fallback
    }
  } catch (e) {
    _showErrorSnackbar('Failed to share via email: $e');
  }
}

Future<void> _rateApp() async {
  try {
    final shareService = ShareService();
    await shareService.rateApp();
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Could not open app store: $e'),
        backgroundColor: Colors.orange,
      ),
    );
  }
}

  /*void _rateApp() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rate App'),
        content: const Text('Would you like to rate Promora AI on the app store?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Later'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Thank you for your rating!'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: const Text('Rate Now'),
          ),
        ],
      ),
    );
  }*/
}

// Models
enum NavItemType {
  home,
  newItems,
  imagePicker,
  trending,
  favorite,
}

class BottomNavigationItem {
  final IconData icon;
  final String label;
  final NavItemType type;

  BottomNavigationItem({
    required this.icon,
    required this.label,
    required this.type,
  });
}
