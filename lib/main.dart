import 'package:flutter/material.dart';

void main(){

  runApp(PokemonStarterApp());
}


class PokemonStarterApp extends StatelessWidget {
  const PokemonStarterApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(

      theme: ThemeData(useMaterial3: true), //padrões montados que terá no app do Google
      home: PokemonStaterScreen(),

    );
  }
}

//Stateful porque muda de estado o app
class PokemonStaterScreen extends StatefulWidget {
  const PokemonStaterScreen({super.key});

  @override
  State<PokemonStaterScreen> createState() => _PokemonStaterScreenState();
}

class _PokemonStaterScreenState extends State<PokemonStaterScreen> {

  Pokemon pokemonSelected = starters.first;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Column(
      
        children: [
          PokeHeader("Escolha seu Pokemon inicial",),
          PokemonCard(pokemonSelected),
          
          ], //colocar informções na tela
      ),
    );
  }
}


//Texto inicial
class PokeHeader extends StatelessWidget {
  const PokeHeader(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {

    return Text(text, style: TextStyle(

      fontSize: 22, fontWeight: FontWeight.bold
    ),);
  }
}


//Classe para representar o main
class Pokemon{

  final String name;
  final String image;

  Pokemon({required this.name, required this.image});
  
}


final starters = [
  Pokemon(name: "Bulbassaur", image: "images/bulbassaur.png"),
  Pokemon(name: "Charmander", image: "images/charmander.png"),
  Pokemon(name: "Squirtle", image: "images/squirtle.png"),
];


class PokemonCard extends StatelessWidget {
  const PokemonCard(this.pokemon, {super.key});

  final Pokemon pokemon;

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [

        Image.asset(pokemon.image, width: 250, height: 250,),

        Text(
          pokemon.name.toUpperCase(), style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        )
      ],
    );
  }
}