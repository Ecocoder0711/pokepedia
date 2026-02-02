import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pokepedia/model/pokemon_model.dart';

class DetailScreen extends StatelessWidget {
  final PokemonModel pokemon;
  const DetailScreen({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.redAccent, // Background color matching the theme
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(pokemon.name.toUpperCase()),
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          // White container at the bottom
          Positioned(
            bottom: 0,
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height * 0.6,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 100.0, left: 20, right: 20),
                child: Column(
                  children: [
                    Text(
                      "Details",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "This is where you could add more stats like Type, Height, or Weight by expanding the Pokemon Model!",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Pokemon Image sitting on top
          Positioned(
            top: 50,
            child: Hero(
              tag: pokemon.id,
              child: Image.network(
                pokemon.imageURL,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
