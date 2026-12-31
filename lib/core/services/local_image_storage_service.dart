import 'dart:io';

import 'package:path_provider/path_provider.dart';

/// Persists captured/selected wall images in the app's local documents directory
/// so image paths remain valid across app restarts.
class LocalImageStorageService {
  const LocalImageStorageService();

  Future<String> persistImage(String sourcePath) async {
    final sourceFile = File(sourcePath);
    if (!await sourceFile.exists()) {
      throw const FileSystemException('Selected image file does not exist.');
    }

    final docsDir = await getApplicationDocumentsDirectory();
    final imagesDir = Directory('${docsDir.path}/wallscan_images');
    if (!await imagesDir.exists()) {
      await imagesDir.create(recursive: true);
    }

    final ext = sourcePath.contains('.')
        ? sourcePath.split('.').last.toLowerCase()
        : 'jpg';
    final fileName = 'wall_${DateTime.now().millisecondsSinceEpoch}.$ext';
    final targetPath = '${imagesDir.path}/$fileName';
    final savedFile = await sourceFile.copy(targetPath);
    return savedFile.path;
  }

  Future<void> deleteImageIfExists(String? imagePath) async {
    if (imagePath == null || imagePath.isEmpty) return;
    try {
      final file = File(imagePath);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (_) {
      // Ignore cleanup errors for missing or read-only files.
    }
  }
}
