import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path/path.dart';

class FileHelper {
  static Future<MultipartFile> getMultipartFileFromPath(String filePath) async {
    try {
      File file = File(filePath);
      if (!await file.exists()) {
        throw Exception("The file does not exist at the given path.");
      }

      return await MultipartFile.fromFile(
        file.path,
        filename: basename(file.path),
      );
    } catch (e) {
      throw Exception("Failed to convert the file to MultipartFile: $e");
    }
  }
}
