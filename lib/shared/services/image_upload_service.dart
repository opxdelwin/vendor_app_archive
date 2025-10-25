// Firebase Storage image upload service
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../../flutter_flow/logger.dart';

class ImageUploadService {
  static final FirebaseStorage _storage = FirebaseStorage.instance;

  /// Upload a single image to Firebase Storage at the specified path
  /// Returns the permanent download URL
  static Future<String?> uploadSingleImage({
    required Uint8List imageBytes,
    required String fileName,
    required String storagePath,
    required String contentType,
    Map<String, String>? metadata,
  }) async {
    try {
      // Create reference to the file location
      final Reference ref = _storage.ref().child('$storagePath/$fileName');

      // Set metadata if provided
      SettableMetadata? settableMetadata;
      if (metadata != null) {
        settableMetadata = SettableMetadata(
          customMetadata: metadata,
          contentType: contentType,
        );
      }

      // Upload the file
      final UploadTask uploadTask = ref.putData(imageBytes, settableMetadata);

      // Wait for upload completion
      final TaskSnapshot snapshot = await uploadTask;

      // Get the download URL
      final String downloadUrl = await snapshot.ref.getDownloadURL();

      Logger.i('Image uploaded successfully: $downloadUrl');
      return downloadUrl;
    } catch (e) {
      Logger.e('Error uploading single image: $e');
      return null;
    }
  }

  /// Upload multiple images to Firebase Storage
  /// Returns list of permanent download URLs
  static Future<List<String>> uploadMultipleImages({
    required List<Uint8List> imagesBytesList,
    required List<String> fileNames,
    required String storagePath,
    required String contentType,
    Map<String, String>? metadata,
  }) async {
    List<String> uploadedUrls = [];

    for (int i = 0; i < imagesBytesList.length; i++) {
      final String? url = await uploadSingleImage(
        imageBytes: imagesBytesList[i],
        fileName: fileNames[i],
        storagePath: storagePath,
        contentType: contentType,
        metadata: metadata,
      );

      if (url != null) {
        uploadedUrls.add(url);
      }
    }

    return uploadedUrls;
  }

  /// Upload driver documents (DL and Aadhar)
  static Future<Map<String, String?>> uploadDriverDocuments({
    required String driverId,
    PlatformFile? dlImageFile,
    PlatformFile? aadharImageFile,
  }) async {
    Map<String, String?> urls = {};

    try {
      // Upload Driving License
      if (dlImageFile != null) {
        final String? dlUrl = await uploadSingleImage(
          imageBytes: await dlImageFile.xFile.readAsBytes(),
          fileName: dlImageFile.xFile.name,
          storagePath: 'drivers/$driverId/documents',
          contentType: dlImageFile.xFile.mimeType ?? 'image/jpeg',
          metadata: {
            'driver_id': driverId,
            'document_type': 'driving_license',
            'uploaded_at': DateTime.now().toIso8601String(),
          },
        );
        urls['driving_license'] = dlUrl;
      }

      // Upload Aadhar Card
      if (aadharImageFile != null) {
        final String? aadharUrl = await uploadSingleImage(
          imageBytes: await aadharImageFile.xFile.readAsBytes(),
          fileName: aadharImageFile.xFile.name,
          storagePath: 'drivers/$driverId/documents',
          contentType: aadharImageFile.xFile.mimeType ?? 'image/jpeg',
          metadata: {
            'driver_id': driverId,
            'document_type': 'aadhar_card',
            'uploaded_at': DateTime.now().toIso8601String(),
          },
        );
        urls['aadhar_card'] = aadharUrl;
      }

      return urls;
    } catch (e) {
      Logger.e('Error uploading driver documents: $e');
      return urls;
    }
  }

  /// Upload category preview image
  static Future<String?> uploadCategoryImage({
    required String categoryId,
    required PlatformFile imageFile,
  }) async {
    return await uploadSingleImage(
      imageBytes: await imageFile.xFile.readAsBytes(),
      fileName: imageFile.xFile.name,
      storagePath: 'categories/$categoryId',
      contentType: imageFile.xFile.mimeType ?? 'image/jpeg',
      metadata: {
        'category_id': categoryId,
        'uploaded_at': DateTime.now().toIso8601String(),
      },
    );
  }

  /// Upload single product image
  static Future<String?> uploadProductImage({
    required String productId,
    required PlatformFile imageFile,
    bool isPrimary = false,
  }) async {
    return await uploadSingleImage(
      imageBytes: await imageFile.xFile.readAsBytes(),
      fileName: imageFile.xFile.name,
      storagePath: 'products/$productId/images',
      contentType: imageFile.xFile.mimeType ?? 'image/jpeg',
      metadata: {
        'product_id': productId,
        'image_type': isPrimary ? 'primary' : 'secondary',
        'uploaded_at': DateTime.now().toIso8601String(),
      },
    );
  }

  /// Upload multiple product images
  static Future<List<String>> uploadProductImages({
    required String productId,
    required List<PlatformFile> imagesList,
    required List<String> fileNames,
    List<bool>? isPrimaryList,
  }) async {
    List<String> uploadedUrls = [];

    for (int i = 0; i < imagesList.length; i++) {
      final bool isPrimary = isPrimaryList != null && i < isPrimaryList.length
          ? isPrimaryList[i]
          : i == 0; // First image is primary by default

      final String? url = await uploadProductImage(
        productId: productId,
        imageFile: imagesList[i],
        isPrimary: isPrimary,
      );

      if (url != null) {
        uploadedUrls.add(url);
      }
    }

    return uploadedUrls;
  }

  /// Delete an image from Firebase Storage
  static Future<bool> deleteImage(String downloadUrl) async {
    try {
      final Reference ref = _storage.refFromURL(downloadUrl);
      await ref.delete();
      Logger.i('Image deleted successfully: $downloadUrl');
      return true;
    } catch (e) {
      Logger.e('Error deleting image: $e');
      return false;
    }
  }
}
