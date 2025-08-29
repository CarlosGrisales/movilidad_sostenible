import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/models/trips/favorite_place_model.dart';
import 'package:appimotion_plus/ui/providers/utils_home/favorite_place_provider.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/custom_textfield.dart';

/// Clase `FavoriteTripDialog`.
///
/// Este widget muestra un diálogo para agregar o editar un lugar favorito.
///
/// ### Características:
/// - Permite al usuario agregar un nuevo lugar favorito o editar uno existente.
/// - Incluye un campo de texto para ingresar el nombre del lugar.
/// - Proporciona botones para cancelar o aceptar la acción.
///

class FavoriteTripDialog {
  final BuildContext context;
  FavoriteTripDialog({required this.context});

  void showFavoriteTrip(FavoritePlaceModel favoritePlace, bool add) {
    final TextEditingController name =
        TextEditingController(text: add ? '' : favoritePlace.namePlace);
    final size = MediaQuery.of(context).size;

    showDialog(
      context: context,
      builder: (_) => Consumer(
        builder: (context, ref, child) {
          return AlertDialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
              side: const BorderSide(color: Color(0xFF003087)),
            ),
            title: Text(AppLocalizations.of(context)!
                .dialogs_favorite_trip_dialog_text),
            content: SingleChildScrollView(
              child: Container(
                height: size.height * 0.14,
                padding: EdgeInsets.symmetric(
                  vertical: size.height * 0.01,
                ),
                child: Column(
                  children: [
                    CustomTextField(
                      showAsterisk: true,
                      label: '',
                      keyboardType: TextInputType.name,
                      hintText: AppLocalizations.of(context)!
                          .dialogs_favorite_trip_dialog_hint,
                      labelColor: const Color.fromARGB(255, 57, 56, 56),
                      obscureText: false,
                      controller: name,
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  name.dispose();
                  Navigator.pop(context);
                },
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.all(15),
                  backgroundColor: Colors.white,
                  textStyle: const TextStyle(color: Color(0xFF003087)),
                ),
                child: CustomText(
                  key: const Key('cancel_button'),
                  text: AppLocalizations.of(context)!.cancel,
                  isBold: true,
                  fontSize: 1.5,
                  textColor: const Color(0xFF003087),
                ),
              ),
              TextButton(
                key: const Key('accept_button'),
                onPressed: () async {
                  final notifier = ref.read(favoritePlaceProvider.notifier);
                  if (add) {
                    final updatedFavoritePlace =
                        favoritePlace.copyWith(namePlace: name.text);
                    await notifier.addFavoritePlace(updatedFavoritePlace);
                  } else {
                    await notifier.updateFavoritePlace(
                        favoritePlace.id!, name.text);
                  }
                  name.dispose();
                  Navigator.pop(context);
                },
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.all(15),
                  backgroundColor: const Color(0xFF003087),
                  textStyle: const TextStyle(color: Colors.white),
                ),
                child: CustomText(
                  text: AppLocalizations.of(context)!.accept,
                  isBold: true,
                  fontSize: 1.5,
                  textColor: Colors.white,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
