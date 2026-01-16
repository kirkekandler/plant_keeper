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
          final benchmark = jsonMap['watering_general_benchmark'];
          final val = benchmark['value'];
          final unit = benchmark['unit'];
          if (val != null) {
            int parsedVal = _parseFrequency(val.toString());
            if (unit != null && unit.toString().toLowerCase().contains('week')) {
              parsedVal = parsedVal * 7;
            }
            frequency = parsedVal;
          }
        }

        print("DEBUG: API Value: ${jsonMap['watering_general_benchmark']} -> Parsed: $frequency");

        Map<String, String> careGuides = {};

        if (jsonMap['care_guides'] != null) {
          final guideUrlString = jsonMap['care_guides'] as String;
          if (guideUrlString.startsWith('http')) {
            careGuides = await _fetchCareGuides(guideUrlString);
          }
        }

        String? imageUrl;
        if (jsonMap['default_image'] != null) {
          imageUrl = jsonMap['default_image']['original_url'];
        }

        final sunlight = (jsonMap['sunlight'] as List?)?.map((e) => e.toString()).toList();

        String? hardinessString;
        final hardinessData = jsonMap['hardiness'];

        if (hardinessData != null && hardinessData is Map) {
          final min = hardinessData['min'];
          final max = hardinessData['max'];

          if (min != null && max != null && min != max) {
            hardinessString = "$min - $max";
          } else if (min != null) {
            hardinessString = "$min";
          }
        }

        return Plant(
          userId: userId,
          nickname: jsonMap['common_name'] ?? 'Unknown Plant',
          species: (jsonMap['scientific_name'] as List?)?.first ?? '',
          waterFrequencyDays: frequency,
          lastWatered: DateTime.now(),
          imageUrl: imageUrl,

          careGuides: careGuides.isNotEmpty ? careGuides : null,
          sunlight: sunlight,
          hardinessZone: hardinessString,
        );
      }
    } catch (e) {
      print("Detail API Error: $e");
    }
    return null;
  }

  Future<Map<String, String>> _fetchCareGuides(String url) async {
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final dataList = data['data'] as List;

        if (dataList.isNotEmpty) {
          final sections = dataList[0]['section'] as List;
          final Map<String, String> result = {};

          for (var section in sections) {
            final type = section['type'].toString();
            final desc = section['description'].toString();
            result[type] = desc;
          }
          return result;
        }
      }
    } catch (e) {
      print("Care Guide Fetch Error: $e");
    }
    return {};
  }

  int _parseFrequency(String value) {
    try {
      final numbers = RegExp(r'\d+')
          .allMatches(value)
          .map((m) => int.parse(m.group(0)!))
          .toList();

      if (numbers.isEmpty) return PlantConstants.waterFrequencyDays;

      if (numbers.length == 1) {
        return numbers.first;
      }

      if (numbers.length >= 2) {
        final min = numbers[0];
        final max = numbers[1];
        return ((min + max) / 2).round();
      }

      return PlantConstants.waterFrequencyDays;
    } catch (e) {
      print("Parsing Error ($value): $e");
      return PlantConstants.waterFrequencyDays;
    }
  }
}