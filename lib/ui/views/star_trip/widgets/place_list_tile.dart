import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';

/// Clase `PlaceListTile`.
///
/// Este widget representa un elemento de lista que muestra información sobre un lugar, incluyendo un texto principal, una dirección opcional y un ícono opcional.
///
/// ### Características:
/// - Muestra un texto principal destacado.
/// - Incluye una dirección opcional como subtítulo.
/// - Admite un ícono opcional como elemento de la derecha.
///
/// ### Parámetros:
/// - **`mainText`**: Texto principal que se mostrará en el título.
/// - **`address`** *(opcional)*: Dirección o texto adicional que se mostrará como subtítulo.
/// - **`icon`** *(opcional)*: Ícono que se mostrará en el extremo derecho del elemento.
///
/// ### Ejemplo de uso:
/// ```dart
/// PlaceListTile(
///   mainText: "Nombre del lugar",
///   address: "Dirección del lugar",
///   icon: Icon(Icons.place),
/// )
/// ```

class PlaceListTile extends StatefulWidget {
  /// Texto principal que se mostrará en el título.
  final String mainText;

  /// Dirección o texto adicional que se mostrará como subtítulo (opcional).
  final String? address;

  /// Ícono que se mostrará en el extremo derecho del elemento (opcional).
  final Icon? icon;

  /// Constructor de la clase `PlaceListTile`.
  const PlaceListTile({
    super.key,
    required this.mainText,
    this.address,
    this.icon,
  });

  @override
  State<PlaceListTile> createState() => _PlaceListTileState();
}

class _PlaceListTileState extends State<PlaceListTile> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
            title: CustomText(
              text: widget.mainText,
              fontSize: 2,
              isBold: true,
              textColor: Colors.black,
            ),
            subtitle: CustomText(
              text: widget.address == null ? "" : widget.address!,
              fontSize: 1.5,
              isBold: false,
              textColor: Colors.grey,
            ),
            trailing: widget.icon),
      ],
    );
  }
}
