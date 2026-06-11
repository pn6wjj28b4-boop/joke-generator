import 'package:flutter/material.dart';
import '../models/joke.dart';
import '../services/joke_api_service.dart';

class JokeProvider extends ChangeNotifier {
  Joke? _currentJoke;
  bool _isLoading = false;
  String? _error;
  String _selectedCategory = 'Any';

  Joke? get currentJoke => _currentJoke;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get selectedCategory => _selectedCategory;

  final List<String> categories = [
    'Any',
    'General',
    'Programming',
    'Knock-knock',
  ];

  JokeProvider() {
    getNewJoke();
  }

  Future<void> getNewJoke() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      if (_selectedCategory == 'Any') {
        _currentJoke = await JokeApiService.getRandomJoke();
      } else {
        _currentJoke = await JokeApiService.getJokeByCategory(_selectedCategory);
      }
      _error = null;
    } catch (e) {
      _error = e.toString();
      _currentJoke = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
    getNewJoke();
  }
}
