import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/joke.dart';

class JokeApiService {
  static const String baseUrl = 'https://jokeapi.dev/random';

  static Future<Joke> getRandomJoke() async {
    try {
      final response = await http.get(
        Uri.parse(baseUrl),
      ).timeout(
        const Duration(seconds: 10),
        onTimeout: () => throw Exception('Request timeout'),
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        return Joke.fromJson(jsonData);
      } else if (response.statusCode == 429) {
        throw Exception('Too many requests. Please wait a moment.');
      } else {
        throw Exception('Failed to load joke. Status: ${response.statusCode}');
      }
    } on http.ClientException catch (e) {
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  static Future<Joke> getJokeByCategory(String category) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl?category=$category'),
      ).timeout(
        const Duration(seconds: 10),
        onTimeout: () => throw Exception('Request timeout'),
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        return Joke.fromJson(jsonData);
      } else if (response.statusCode == 429) {
        throw Exception('Too many requests. Please wait a moment.');
      } else {
        throw Exception('Failed to load joke. Status: ${response.statusCode}');
      }
    } on http.ClientException catch (e) {
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
