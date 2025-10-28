import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

void main() {
  runApp(const PhotoGalleryApp());
}

class PhotoGalleryApp extends StatelessWidget {
  const PhotoGalleryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Photo Gallery',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const PhotoGalleryScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PhotoGalleryScreen extends StatefulWidget {
  const PhotoGalleryScreen({super.key});

  @override
  State<PhotoGalleryScreen> createState() => _PhotoGalleryScreenState();
}

class _PhotoGalleryScreenState extends State<PhotoGalleryScreen> {
  final ImagePicker _picker = ImagePicker();
  List<File> _images = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadImages();
  }

  // Load images from local storage
  Future<void> _loadImages() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // For web platform, we can't load from file system
      if (kIsWeb) {
        setState(() {
          _images = [];
        });
        return;
      }

      final directory = await getApplicationDocumentsDirectory();
      final galleryDir = Directory(path.join(directory.path, 'photo_gallery'));
      
      if (await galleryDir.exists()) {
        final files = await galleryDir.list().toList();
        final imageFiles = files
            .where((file) => file is File && _isImageFile(file.path))
            .cast<File>()
            .toList();
        
        setState(() {
          _images = imageFiles;
        });
      }
    } catch (e) {
      _showErrorSnackBar('Error loading images: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  // Check if file is an image
  bool _isImageFile(String filePath) {
    final extension = path.extension(filePath).toLowerCase();
    return ['.jpg', '.jpeg', '.png', '.gif', '.bmp', '.webp'].contains(extension);
  }

  // Request camera permission
  Future<bool> _requestCameraPermission() async {
    // For web platform, camera permission is handled differently
    if (kIsWeb) {
      return true; // Web handles camera permission through browser
    }
    
    // Check if camera permission is already granted
    var status = await Permission.camera.status;
    if (status == PermissionStatus.granted) {
      return true;
    }
    
    // Request camera permission
    status = await Permission.camera.request();
    return status == PermissionStatus.granted;
  }

  // Request storage permission
  Future<bool> _requestStoragePermission() async {
    // For web platform, storage permission is not needed
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS || kIsWeb) {
      return true;
    }
    
    // For Android 13+ (API 33+), use READ_MEDIA_IMAGES instead of storage
    if (Platform.isAndroid) {
      var status = await Permission.photos.status;
      if (status == PermissionStatus.granted) {
        return true;
      }
      status = await Permission.photos.request();
      return status == PermissionStatus.granted;
    }
    
    // For older Android versions
    var status = await Permission.storage.status;
    if (status == PermissionStatus.granted) {
      return true;
    }
    status = await Permission.storage.request();
    return status == PermissionStatus.granted;
  }

  // Take picture from camera
  Future<void> _takePicture() async {
    try {
      // Request camera permission
      if (!await _requestCameraPermission()) {
        _showErrorSnackBar('Camera permission denied. Please enable camera permission in settings.');
        return;
      }

      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
        maxWidth: 1920,
        maxHeight: 1080,
      );

      if (image != null) {
        await _saveImage(File(image.path));
        _showSuccessSnackBar('Photo captured successfully!');
      } else {
        _showErrorSnackBar('No photo was taken');
      }
    } catch (e) {
      // If camera fails on web, suggest using gallery instead
      if (kIsWeb) {
        _showErrorSnackBar('Camera not available on web. Please use "Choose from Gallery" instead.');
      } else {
        _showErrorSnackBar('Error taking picture: $e');
      }
    }
  }

  // Pick image from gallery
  Future<void> _pickFromGallery() async {
    try {
      // For web platform, no storage permission needed
      if (!kIsWeb) {
        // Request storage permission only for mobile platforms
        if (!await _requestStoragePermission()) {
          _showErrorSnackBar('Storage permission denied. Please enable photo access permission in settings.');
          return;
        }
      }

      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1920,
        maxHeight: 1080,
      );

      if (image != null) {
        await _saveImage(File(image.path));
        _showSuccessSnackBar('Image added successfully!');
      } else {
        _showErrorSnackBar('No image was selected');
      }
    } catch (e) {
      _showErrorSnackBar('Error picking image: $e');
    }
  }

  // Save image to local storage
  Future<void> _saveImage(File imageFile) async {
    try {
      // For web platform, we'll store images in memory instead of file system
      if (kIsWeb) {
        setState(() {
          _images.add(imageFile);
        });
        return;
      }

      final directory = await getApplicationDocumentsDirectory();
      final galleryDir = Directory(path.join(directory.path, 'photo_gallery'));
      
      // Create gallery directory if it doesn't exist
      if (!await galleryDir.exists()) {
        await galleryDir.create(recursive: true);
      }

      // Generate unique filename
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final extension = path.extension(imageFile.path);
      final fileName = 'photo_$timestamp$extension';
      final newPath = path.join(galleryDir.path, fileName);

      // Copy image to gallery directory
      await imageFile.copy(newPath);

      // Add to images list
      setState(() {
        _images.add(File(newPath));
      });
    } catch (e) {
      _showErrorSnackBar('Error saving image: $e');
    }
  }

  // Delete image
  Future<void> _deleteImage(int index) async {
    try {
      final image = _images[index];
      
      // For web platform, we don't need to delete from file system
      if (!kIsWeb) {
        await image.delete();
      }
      
      setState(() {
        _images.removeAt(index);
      });
      
      _showSuccessSnackBar('Image deleted');
    } catch (e) {
      _showErrorSnackBar('Error deleting image: $e');
    }
  }

  // Show error snackbar
  void _showErrorSnackBar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  // Show success snackbar
  void _showSuccessSnackBar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  // Build image widget that works on all platforms
  Widget _buildImageWidget(File imageFile) {
    if (kIsWeb) {
      // For web, convert File to bytes and use Image.memory
      return FutureBuilder<Uint8List>(
        future: imageFile.readAsBytes(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return Image.memory(
              snapshot.data!,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[300],
                  child: const Icon(
                    Icons.error,
                    color: Colors.red,
                    size: 50,
                  ),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Container(
              color: Colors.grey[300],
              child: const Icon(
                Icons.error,
                color: Colors.red,
                size: 50,
              ),
            );
          } else {
            return Container(
              color: Colors.grey[300],
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            );
          }
        },
      );
    } else {
      // For mobile/desktop, use Image.file
      return Image.file(
        imageFile,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.grey[300],
            child: const Icon(
              Icons.error,
              color: Colors.red,
              size: 50,
            ),
          );
        },
      );
    }
  }

  // Show image picker options
  void _showImagePickerOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Add Photo',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildOptionButton(
                      icon: Icons.camera_alt,
                      label: 'Take Photo',
                      onTap: () {
                        Navigator.pop(context);
                        _takePicture();
                      },
                    ),
                    _buildOptionButton(
                      icon: Icons.photo_library,
                      label: 'Choose from Gallery',
                      onTap: () {
                        Navigator.pop(context);
                        _pickFromGallery();
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOptionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
        decoration: BoxDecoration(
          color: Colors.blue[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.blue[200]!),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 40,
              color: Colors.blue[600],
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: Colors.blue[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Photo Gallery'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 2,
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _images.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.photo_library_outlined,
                        size: 100,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No photos yet',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tap the + button to add photos',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(8),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 1,
                  ),
                  itemCount: _images.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onLongPress: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Delete Photo'),
                            content: const Text('Are you sure you want to delete this photo?'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Cancel'),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                  _deleteImage(index);
                                },
                                child: const Text(
                                  'Delete',
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: _buildImageWidget(_images[index]),
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showImagePickerOptions,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Photo'),
      ),
    );
  }
}