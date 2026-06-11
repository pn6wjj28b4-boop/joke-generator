# Joke Generator - Flutter App

A simple and fun Flutter application that generates random jokes using the JokeAPI.

## Features

- 🤣 Generate random jokes with a button tap
- 🌐 Fetch jokes from external API (JokeAPI)
- 📱 Clean and user-friendly interface
- ⚡ Fast and responsive
- 🔄 Support for multiple joke types (General, Programming, Knock-knock)
- 💾 Favorite jokes (coming soon)
- 🌙 Dark mode support

## Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK
- An IDE (VS Code, Android Studio, or Xcode)

### Installation

1. Clone the repository:
```bash
git clone https://github.com/pn6wjj28b4-boop/joke-generator.git
cd joke-generator
```

2. Get dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── models/
│   └── joke.dart               # Joke data model
├── services/
│   └── joke_api_service.dart   # API integration
├── providers/
│   └── joke_provider.dart      # State management
└── screens/
    └── joke_screen.dart        # Main joke display screen
```

## How It Works

1. **API Used**: [JokeAPI](https://jokeapi.dev/) - Free joke API
2. **HTTP Client**: Uses `http` package for API calls
3. **State Management**: Provider package for state management
4. **Error Handling**: Graceful error handling with user-friendly messages

## API Endpoints

- General Jokes: `https://jokeapi.dev/random?type=single`
- Two-Part Jokes: `https://jokeapi.dev/random?type=twopart`
- Programming Jokes: `https://jokeapi.dev/random?category=Programming`
- Knock-knock Jokes: `https://jokeapi.dev/random?category=Knock-knock`

## Technologies Used

- **Flutter**: UI framework
- **Provider**: State management
- **HTTP**: For API requests
- **Dart**: Programming language
- **JokeAPI**: External API

## Future Enhancements

- [ ] Save favorite jokes locally
- [ ] Share jokes on social media
- [ ] Filter jokes by category
- [ ] Search jokes
- [ ] Dark/Light theme toggle
- [ ] Joke history
- [ ] Offline support

## License

This project is open source and available under the MIT License.

## Contributing

Feel free to fork this repository and submit pull requests!
