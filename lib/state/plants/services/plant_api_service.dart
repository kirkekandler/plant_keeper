import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:plant_keeper/state/constants/plant_api_constants.dart';
import 'package:plant_keeper/state/constants/plant_constants.dart';
import 'package:plant_keeper/state/plants/models/plant.dart';

class PlantApiService {
  static const String _apiKey = PlantApiConstants.apiKey;
  static const String _baseUrl = PlantApiConstants.baseUrl;

  Future<List<Map<String, dynamic>>> searchPlants(String query) async {
    if (query.isEmpty) return [];

    final url = Uri.parse('$_baseUrl/species-list?key=$_apiKey&q=$query');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final rawList = data['data'] as List;

        final filteredList = rawList.where((item) {
          final id = item['id'];
          return id is int && id <= 3000;
        }).toList();

        return List<Map<String, dynamic>>.from(filteredList);
      } else {
        throw Exception('Failed to load plants');
      }
    } catch (e) {
      print("API Error: $e");
      return [];
    }
  }

  Future<Plant?> getPlantDetailsForForm(int plantId, String userId) async {
    final url = Uri.parse('$_baseUrl/species/details/$plantId?key=$_apiKey');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonMap = json.decode(response.body);

        int frequency = PlantConstants.waterFrequencyDays;
        if (jsonMap['watering_general_benchmark'] != null) {
          final val = jsonMap['watering_general_benchmark']['value'];
          if (val != null) {
            frequency = _parseFrequency(val.toString());
          }
        }

        String? imageUrl;
        if (jsonMap['default_image'] != null) {
          imageUrl = jsonMap['default_image']['original_url'];
        }

        final description = jsonMap['description'] as String?;
        final sunlight = (jsonMap['sunlight'] as List?)?.map((e) => e.toString()).toList();
        final soil = (jsonMap['soil'] as List?)?.map((e) => e.toString()).toList();

        return Plant(
          userId: userId,
          nickname: jsonMap['common_name'] ?? 'Unknown Plant',
          species: (jsonMap['scientific_name'] as List?)?.first ?? '',
          waterFrequencyDays: frequency,
          lastWatered: DateTime.now(),
          imageUrl: imageUrl,

          description: description,
          sunlight: sunlight,
          soil: soil,
        );
      }
    } catch (e) {
      print("Detail API Error: $e");
    }
    return null;
  }

  int _parseFrequency(String value) {
    try {
      if (value.contains('-')) {
        final parts = value.split('-');
        final min = int.parse(parts[0].trim());
        final max = int.parse(parts[1].trim());
        return ((min + max) / 2).round();
      }
      return int.parse(value);
    } catch (e) {
      return PlantConstants.waterFrequencyDays;
    }
  }
}