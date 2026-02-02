<div align="center">
  <h1>🔴 Pokepedia 🔵</h1>
  <p><strong>Your Ultimate Pokémon Encyclopedia</strong></p>
  
  ![Flutter](https://img.shields.io/badge/Flutter-3.10.7-02569B?style=for-the-badge&logo=flutter&logoColor=white)
  ![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
  ![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)
  
  <p>A beautiful, modern Flutter application that brings the world of Pokémon to your fingertips using the PokeAPI</p>
</div>

---

## 📱 App Demo

<div align="center">
  <img src="assets/video/pokepedia.gif" alt="Pokepedia Demo" width="300"/>
</div>

---

## ✨ Features

- 🎮 **Interactive Login** - Personalized trainer welcome with Pikachu animation
- 📋 **Pokémon Grid Display** - Browse through 100+ Pokémon in an elegant grid layout
- 🖼️ **High-Quality Artwork** - Official Pokémon artwork with cached image loading
- 🎨 **Beautiful UI** - Modern design with smooth animations and transitions
- 📊 **Detail View** - Dedicated screen for each Pokémon with detailed information
- ⚡ **Fast Performance** - Optimized with image caching and efficient API calls
- 🎭 **Custom Animations** - Lottie animations for enhanced user experience
- 👤 **User Personalization** - Greet users by their trainer name

---

## 🎯 App Architecture & Logic Flow

### **1. Application Initialization**
```
main.dart → Initializes the Flutter app
    ↓
runapp.dart → Sets up MaterialApp with theme and routing
    ↓
login_screen.dart → Entry point for user interaction
```

### **2. User Authentication Flow**
```
User enters Trainer Name
    ↓
Input Validation (Non-empty check)
    ↓
Navigation to Home Screen
    ↓
Username passed as parameter
```

### **3. Data Fetching Logic**
```
home_screen.dart (initState)
    ↓
api_services.dart → fetchPokemon()
    ↓
HTTP GET Request to PokeAPI
    ↓
JSON Response Parsing
    ↓
Convert to List<PokemonModel>
    ↓
Display in GridView
```

### **4. Pokémon Model Structure**
```dart
PokemonModel {
  - id: Extracted from API URL
  - name: Pokémon name
  - url: API reference URL
  - imageURL: Generated artwork URL
}
```

### **5. UI Rendering Pipeline**
```
FutureBuilder (Manages async state)
    ↓
ConnectionState.waiting → Show Loading Indicator
    ↓
Snapshot.hasError → Display Error Message
    ↓
Snapshot.hasData → Render GridView
    ↓
pokemon_card.dart → Individual Card Widget
    ↓
Tap Event → Navigate to detail_screen.dart
```

### **6. Image Loading Strategy**
```
CachedNetworkImage
    ↓
Check Cache
    ↓
If Cached → Load from Memory
    ↓
If Not Cached → Download → Cache → Display
    ↓
Show Placeholder during loading
```

---

## 🏗️ Project Structure

```
lib/
├── main.dart                    # App entry point
├── runapp.dart                  # App configuration
├── model/
│   └── pokemon_model.dart       # Data model with JSON parsing
├── screens/
│   ├── login_screen.dart        # User login with Lottie animation
│   ├── home_screen.dart         # Main grid view of Pokémon
│   └── detail_screen.dart       # Detailed Pokémon information
├── services/
│   └── api_services.dart        # PokeAPI integration
└── widgets/
    └── pokemon_card.dart        # Reusable Pokémon card widget

assets/
├── animations/
│   └── Pikachu.json            # Lottie animation file
└── video/
    └── pokepedia.gif           # App demo GIF
```

---

## 🛠️ Technologies Used

| Technology | Purpose |
|-----------|---------|
| **Flutter** | Cross-platform mobile framework |
| **Dart** | Programming language |
| **PokeAPI** | RESTful Pokémon data API |
| **http** | HTTP requests for API calls |
| **Lottie** | JSON-based animations |
| **Google Fonts** | Custom typography (Poppins, Press Start 2P) |
| **CachedNetworkImage** | Efficient image loading and caching |

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.10.7 or higher)
- Dart SDK
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/yourusername/pokepedia.git
cd pokepedia
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

### Build for Production

**Android:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  http: ^1.6.0
  lottie: ^3.3.2
  google_fonts: ^8.0.0
  cached_network_image: ^3.4.1
```

---

## 🎨 Key Implementation Details

### API Service
```dart
// Fetches 100 Pokémon from PokeAPI
Future<List<PokemonModel>> fetchPokemon() async {
  final response = await http.get(
    Uri.parse('https://pokeapi.co/api/v2/pokemon?limit=100')
  );
  // Parse JSON and convert to PokemonModel objects
}
```

### Pokemon Model
```dart
// Extracts ID from URL for artwork generation
factory PokemonModel.fromJson(Map<String, dynamic> json) {
  final idString = url.split('/')[6];
  return PokemonModel(id: int.parse(idString), ...);
}

// Generates high-quality artwork URL
String get imageURL => 
  'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png';
```

### Efficient Grid Display
```dart
GridView.builder(
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    childAspectRatio: 0.85,
  ),
  itemBuilder: (context, index) => PokemonCard(pokemon: pokemonList[index]),
)
```

---

## 🔄 App Workflow

1. **Launch** → Pikachu animation welcomes user
2. **Login** → User enters trainer name
3. **Home Screen** → API fetches 100 Pokémon
4. **Browse** → Grid view displays all Pokémon with cached images
5. **Select** → Tap any Pokémon card
6. **Details** → View detailed information on dedicated screen
7. **Back** → Return to grid and continue exploring

---

## 🌟 Future Enhancements

- [ ] Add Pokémon stats (HP, Attack, Defense, etc.)
- [ ] Implement search and filter functionality
- [ ] Add favorites/wishlist feature
- [ ] Include Pokémon types and abilities
- [ ] Add evolution chain visualization
- [ ] Implement pagination for better performance
- [ ] Dark mode support
- [ ] Offline mode with local database
- [ ] Compare Pokémon feature
- [ ] Pokédex completion tracker

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

- [PokeAPI](https://pokeapi.co/) - The RESTful Pokémon API
- [Flutter](https://flutter.dev/) - UI framework
- [Lottie Files](https://lottiefiles.com/) - Animations
- Pokémon and all respective names are trademark of Nintendo

---

## 📧 Contact

**Your Name** - [@yourhandle](https://twitter.com/yourhandle)

Project Link: [https://github.com/yourusername/pokepedia](https://github.com/yourusername/pokepedia)

---

<div align="center">
  <p>Made with ❤️ and Flutter</p>
  <p>⭐ Star this repo if you found it helpful!</p>
</div>
