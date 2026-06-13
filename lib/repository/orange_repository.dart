import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/orange_model.dart';

class OrangeRepository {
  // Singleton pattern
  static final OrangeRepository _instance = OrangeRepository._internal();
  factory OrangeRepository() => _instance;
  OrangeRepository._internal();

  List<Orange>? _cachedOranges;

  // Load oranges from JSON file
  Future<List<Orange>> loadOranges() async {
    // Return cached data if available
    if (_cachedOranges != null) {
      return _cachedOranges!;
    }

    try {
      // Load JSON file from assets
      final String jsonString = await rootBundle.loadString('assets/orange.json');
      
      // Parse JSON
      final List<dynamic> jsonData = json.decode(jsonString);
      
      // Convert to Orange objects
      _cachedOranges = jsonData.map((json) => Orange.fromJson(json)).toList();
      
      return _cachedOranges!;
    } catch (e) {
      return [];
    }
  }

  // Get orange by ID
  Future<Orange?> getOrangeById(int id) async {
    final oranges = await loadOranges();
    try {
      return oranges.firstWhere((orange) => orange.id == id);
    } catch (e) {
      return null;
    }
  }

  // Search oranges by name
  Future<List<Orange>> searchOranges(String query) async {
    final oranges = await loadOranges();
    if (query.isEmpty) return oranges;
    
    return oranges.where((orange) {
      return orange.name.toLowerCase().contains(query.toLowerCase()) ||
             orange.description.toLowerCase().contains(query.toLowerCase()) ||
             orange.location.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  // Get oranges by location
  Future<List<Orange>> getOrangesByLocation(String location) async {
    final oranges = await loadOranges();
    return oranges.where((orange) {
      return orange.location.toLowerCase().contains(location.toLowerCase());
    }).toList();
  }

  // Clear cache (useful for testing)
  void clearCache() {
    _cachedOranges = null;
  }
}
