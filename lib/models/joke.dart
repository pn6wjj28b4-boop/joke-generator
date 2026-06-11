class Joke {
  final String setup;
  final String delivery;
  final String joke;
  final String category;
  final String type; // 'single' or 'twopart'

  Joke({
    this.setup = '',
    this.delivery = '',
    this.joke = '',
    required this.category,
    required this.type,
  });

  factory Joke.fromJson(Map<String, dynamic> json) {
    return Joke(
      setup: json['setup'] ?? '',
      delivery: json['delivery'] ?? '',
      joke: json['joke'] ?? '',
      category: json['category'] ?? 'General',
      type: json['type'] ?? 'single',
    );
  }

  String getFullJoke() {
    if (type == 'single') {
      return joke;
    } else {
      return '$setup\n\n$delivery';
    }
  }
}
