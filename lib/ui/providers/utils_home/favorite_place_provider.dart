// ignore_for_file: use_build_context_synchronously

import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/controllers/employees/favorite_place_controller.dart';
import 'package:appimotion_plus/models/trips/favorite_place_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../controllers/manegement/headquarter_controller.dart';

/// Proveedor de estado para `FavoritePlaceNotifier`.
///
/// Este proveedor utiliza `flutter_riverpod` para gestionar el estado de los lugares favoritos.
final favoritePlaceProvider =
    StateNotifierProvider<FavoritePlaceNotifier, FavoriteState>((ref) {
  final favoriteController = ref.watch(favoritePlaceControllerProvider);
  final headquarterController = ref.watch(headquarterControllerProvider);
  return FavoritePlaceNotifier(
    favoriteController: favoriteController,
    headquarterController: headquarterController,
  );
});

/// Clase `FavoriteState`.
///
/// Representa el estado de los lugares favoritos, incluyendo la lista de favoritos
/// y la cantidad de sedes favoritas.
class FavoriteState {
  /// Lista de lugares favoritos.
  final List<FavoritePlaceModel>? listFavorite;

  /// Cantidad de sedes favoritas.
  final int heaquart;

  /// Constructor de la clase `FavoriteState`.
  FavoriteState({this.listFavorite, this.heaquart = 0});

  /// Crea una copia del estado actual con valores actualizados.
  ///
  /// ### Parámetros:
  /// - **`listFavorite`**: Nueva lista de lugares favoritos.
  /// - **`heaquart`**: Nueva cantidad de sedes favoritas.
  ///
  /// ### Retorno:
  /// - Una nueva instancia de `FavoriteState` con los valores actualizados.
  FavoriteState copyWith({
    List<FavoritePlaceModel>? listFavorite,
    int? heaquart,
  }) {
    return FavoriteState(
      listFavorite: listFavorite ?? this.listFavorite,
      heaquart: heaquart ?? this.heaquart,
    );
  }
}

/// Clase `FavoritePlaceNotifier`.
///
/// Gestiona la lógica relacionada con los lugares favoritos, incluyendo agregar,
/// actualizar, eliminar y obtener lugares favoritos.
class FavoritePlaceNotifier extends StateNotifier<FavoriteState> {
  /// Controlador para gestionar los lugares favoritos.
  final FavoritePlaceController favoriteController;

  /// Controlador para gestionar las sedes favoritas.
  final HeadquarterController headquarterController;

  /// Constructor de la clase `FavoritePlaceNotifier`.
  FavoritePlaceNotifier({
    required this.favoriteController,
    required this.headquarterController,
  }) : super(FavoriteState(listFavorite: []));

  /// Agrega un lugar favorito.
  ///
  /// ### Parámetros:
  /// - **`favoritePlace`**: Modelo del lugar favorito a agregar.
  Future<void> addFavoritePlace(FavoritePlaceModel favoritePlace) async {
    final response =
        await favoriteController.addFavoritePlaceController(favoritePlace);
    if (response.isNotEmpty) {
      final updatedList = List<FavoritePlaceModel>.from(state.listFavorite!);
      updatedList.add(favoritePlace.copyWith(id: response));
      state = state.copyWith(listFavorite: updatedList);
    }
  }

  /// Actualiza el nombre de un lugar favorito.
  ///
  /// ### Parámetros:
  /// - **`id`**: ID del lugar favorito a actualizar.
  /// - **`namePlace`**: Nuevo nombre del lugar favorito.
  Future<void> updateFavoritePlace(String id, String namePlace) async {
    final success =
        await favoriteController.updateFavoritePlaceController(id, namePlace);
    if (success) {
      final updatedList = state.listFavorite!.map((place) {
        if (place.id == id) {
          return place.copyWith(namePlace: namePlace);
        }
        return place;
      }).toList();
      state = state.copyWith(listFavorite: updatedList);
    }
  }

  /// Elimina un lugar favorito.
  ///
  /// ### Parámetros:
  /// - **`id`**: ID del lugar favorito a eliminar.
  Future<void> deleteFavoritePlace(String id) async {
    final success = await favoriteController.deleteFavoritePlaceController(
        state.listFavorite!, id);
    if (success) {
      final updatedList = state.listFavorite!.where((p) => p.id != id).toList();
      state = state.copyWith(listFavorite: updatedList);
    }
  }

  /// Obtiene la lista de lugares favoritos desde el backend y las sedes favoritas.
  ///
  /// ### Manejo de errores:
  /// - Si ocurre un error al cargar los lugares favoritos, se registra en la consola.
  Future<void> getFavoritePlace() async {
    try {
      final backendFavorites =
          await favoriteController.getFavoritePlaceController();
      final headquarters =
          await headquarterController.getHeadquarterFavoritePlaceController();
      final allFavorites = [...headquarters, ...backendFavorites];
      state = state.copyWith(
        heaquart: headquarters.length,
        listFavorite: allFavorites,
      );
    } catch (e) {
      debugPrint('Error loading favorite places: $e');
    }
  }
}
