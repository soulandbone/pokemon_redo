import 'dart:convert';

import 'package:pokemon_redo/core/exceptions.dart';
import 'package:pokemon_redo/data/datasources/basic_pokemon_api_client.dart';
import 'package:pokemon_redo/data/datasources/pokemon_damages_api_client.dart';
import 'package:pokemon_redo/data/datasources/pokemon_details_api_client.dart';
import 'package:pokemon_redo/data/datasources/pokemon_species_api_client.dart';
import 'package:pokemon_redo/domain/entities/pokemon_damages/pokemon_damages.dart';
import 'package:pokemon_redo/domain/entities/pokemon_details/pokemon_details.dart';
import 'package:pokemon_redo/domain/entities/pokemon_species/pokemon_species.dart';
import 'package:pokemon_redo/domain/pokemon_repository.dart';
import 'package:pokemon_redo/domain/entities/basic_pokemon/basic_pokemon.dart';

class PokemonRepositoryImpl implements PokemonRepository {
  PokemonRepositoryImpl({
    required this.basicPokemonApiClient,
    required this.pokemonDetailsApiClient,
    required this.pokemonSpeciesApiClient,
    required this.pokemonDamagesApiClient,
  });

  final BasicPokemonApiClient basicPokemonApiClient;
  final PokemonDetailsApiClient pokemonDetailsApiClient;
  final PokemonSpeciesApiClient pokemonSpeciesApiClient;
  final PokemonDamagesApiClient pokemonDamagesApiClient;

  @override
  Future<List<BasicPokemon>> getBasicPokemons(int offset, int limit) async {
    final data = await basicPokemonApiClient.fetchBasicPokemonData(
      offset: offset,
      limit: limit,
    );

    try {
      final decodedJson = jsonDecode(data) as Map<String, dynamic>;

      final results = decodedJson['results'] as List<dynamic>;
      return results.map((e) {
        final element = e as Map<String, dynamic>;
        return BasicPokemon.fromJson(element);
      }).toList();
    } catch (e) {
      throw ParseException(
        "there was a problem with the parsing of the basic Pokemons data $e",
      );
    }
  }

  @override
  Future<PokemonDetails> getPokemonDetails(String url) async {
    final data = await pokemonDetailsApiClient.fetchPokemonDetails(url);
    try {
      final decodedJson = jsonDecode(data) as Map<String, dynamic>;
      return PokemonDetails.fromJson(decodedJson);
    } catch (e) {
      throw ParseException(
        "there was a problem with the parsing of the Details data $e",
      );
    }
  }

  @override
  Future<PokemonSpecies> getPokemonSpeciesInfo(String id) async {
    final data = await pokemonSpeciesApiClient.fetchPokemonSpeciesInfo(id);

    try {
      final decodedJson = jsonDecode(data) as Map<String, dynamic>;
      return PokemonSpecies.fromJson(decodedJson);
    } catch (e) {
      throw ParseException(
        "there was a problem with the parsing of the Species Data $e",
      );
    }
  }

  @override
  Future<List<PokemonDamages>> getPokemonDamagesInfo(List<String> types) async {
    final List<String> listOfData = [];

    for (final type in types) {
      final data = await pokemonDamagesApiClient.fetchPokemonDamagesInfo(type);

      listOfData.add(data);
    }

    try {
      return listOfData.map((e) {
        final element = jsonDecode(e) as Map<String, dynamic>;
        return PokemonDamages.fromJson(element);
      }).toList();
    } catch (e) {
      throw ParseException(
        "there was a problem with the parsing of the damages info data $e",
      );
    }
  }
}
