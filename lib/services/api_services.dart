import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pokepedia/model/pokemon_model.dart';

class ApiService {
  // Base URL for the API
  static const String baseUrl = 'https://pokeapi.co/api/v2/pokemon?limit=100';

  // Function to fetch the list
  Future<List<PokemonModel>> fetchPokemon() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> results = data['results'];

        // Map the JSON list to a List of Pokemon objects
        return results.map((json) => PokemonModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load Pokemon');
      }
    } catch (e) {
      throw Exception('Error fetching data: $e');
    }
  }
}