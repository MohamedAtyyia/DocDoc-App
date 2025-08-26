// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';

// class ImagePickerService {
//   final ImagePicker _picker = ImagePicker();

//   /// Pick single image
//   Future<XFile?> pickImage({ImageSource source = ImageSource.gallery}) async {
//     try {
//       final XFile? image = await _picker.pickImage(source: source);
//       return image;
//     } catch (e) {
//       debugPrint("Error picking image: $e");
//       return null;
//     }
//   }

//   /// Pick multiple images
//   Future<List<XFile>> pickMultipleImages() async {
//     try {
//       final List<XFile> images = await _picker.pickMultiImage();
//       return images;
//     } catch (e) {
//       debugPrint("Error picking multiple images: $e");
//       return [];
//     }
//   }

//   /// Retrieve lost data if app was killed during picking
//   Future<XFile?> retrieveLostImage() async {
//     try {
//       final LostDataResponse response = await _picker.retrieveLostData();
//       if (response.isEmpty) return null;

//       if (response.file != null) {
//         return response.file;
//       } else {
//         debugPrint("Lost data exception: ${response.exception}");
//         return null;
//       }
//     } catch (e) {
//       debugPrint("Error retrieving lost data: $e");
//       return null;
//     }
//   }
// }
