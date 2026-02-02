class PokemonModel {
  final int id;
  final String name;
  final String url;

  PokemonModel({required this.id, required this.name, required this.url});

  // factory constructor to create a pokemon from json
  factory PokemonModel.fromJson(Map<String, dynamic> json) {
    final name = json['name'];
    final url = json['url'];

    // Logic to extract id form URL
    final idString = url.split('/')[6];

    return PokemonModel(id: int.parse(idString), name: name, url: url);
  }
// Helper getter to generate the high-quality image URL

String get imageURL =>
    'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png';
}

