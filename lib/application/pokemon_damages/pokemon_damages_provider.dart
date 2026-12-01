import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pokemon_redo/data/repositories/repositories_providers.dart';
import 'package:pokemon_redo/domain/entities/pokemon_damages/pokemon_damages.dart';

/// Weaknesses for a Pokémon's types, cached per type combination.
///
/// The family key is a comma-joined String (e.g. 'grass,poison') instead of
/// a `List<String>`: List `==` compares identity, so every new list would create
/// a new cached instance. Strings compare by content so the same type combination always reuses one cached instance

final pokemonDamagesProvider = FutureProvider.autoDispose
    .family<List<PokemonDamages>, String>((ref, String typesKey) async {
      final repository = ref.read(pokemonRepositoryProvider);

      ref.keepAlive();

      final typesList = typesKey.split(',');

      return repository.getPokemonDamagesInfo(
        typesList,
      ); //then the repository works normally with the List of Types, we needed the comparison here at this level
    });
