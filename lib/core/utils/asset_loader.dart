// lib/core/utils/asset_loader.dart
import 'dart:convert';
import 'package:flutter/services.dart';

class AssetLoader {
  // Load JSON file from assets
  static Future<Map<String, dynamic>> loadJson(String assetPath) async {
    try {
      final jsonString = await rootBundle.loadString(assetPath);
      return json.decode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      throw Exception('Failed to load asset: $assetPath\nError: $e');
    }
  }

  // Load home data specifically
  static Future<Map<String, dynamic>> loadHomeData() async {
    return await loadJson('assets/mock/home_data.json');
  }
}
