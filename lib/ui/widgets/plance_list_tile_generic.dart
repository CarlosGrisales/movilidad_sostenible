import 'package:flutter/material.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';

/// Clase `PlanceListTileGeneric`.
///
/// Este widget personalizado representa un elemento de lista genérico con opciones de personalización.
/// Es útil para mostrar información estructurada en una lista con íconos y texto estilizado.
///
/// ### Características:
/// - Muestra un texto principal (`mainText`) con estilo personalizado.
/// - Incluye un subtítulo opcional (`address`) debajo del texto principal.
/// - Admite íconos personalizados en las posiciones de inicio (`leadingIcon`) y fin (`trailingIcon`).
/// - Permite personalizar el tamaño del texto principal y del subtítulo.
///
/// ### Parámetros:
/// - **`mainText`**: Texto principal que se mostrará en el elemento de la lista (obligatorio).
/// - **`address`**: Subtítulo que se mostrará debajo del texto principal (opcional).
/// - **`typeVehicle`**: Información adicional sobre el tipo de vehículo (opcional, no utilizado en el diseño actual).
/// - **`leadingIcon`**: Widget que se mostrará al inicio del elemento de la lista (opcional).
/// - **`trailingIcon`**: Widget que se mostrará al final del elemento de la lista (opcional).
/// - **`sizeTitle`**: Tamaño del texto principal (opcional, por defecto `2.5`).
/// - **`sizeSubTitle`**: Tamaño del subtítulo (opcional, por defecto `1.5`).
class PlanceListTileGeneric extends StatelessWidget {
  /// Texto principal que se mostrará en el elemento de la lista.
  final String mainText;

  /// Subtítulo que se mostrará debajo del texto principal.
  final String? address;

  /// Información adicional sobre el tipo de vehículo (no utilizado en el diseño actual).
  final String? typeVehicle;

  /// Widget que se mostrará al inicio del elemento de la lista.
  final Widget? leadingIcon;

  /// Widget que se mostrará al final del elemento de la lista.
  final Widget? trailingIcon;

  /// Tamaño del texto principal.
  final double sizeTitle;

  /// Tamaño del subtítulo.
  final double sizeSubTitle;

  /// Constructor de la clase `PlanceListTileGeneric`.
  ///
  /// ### Parámetros:
  /// - **`mainText`**: Texto principal (obligatorio).
  /// - **`address`**: Subtítulo (opcional).
  /// - **`typeVehicle`**: Información adicional (opcional).
  /// - **`leadingIcon`**: Ícono al inicio (opcional).
  /// - **`trailingIcon`**: Ícono al final (opcional).
  /// - **`sizeTitle`**: Tamaño del texto principal (opcional).
  /// - **`sizeSubTitle`**: Tamaño del subtítulo (opcional).
  const PlanceListTileGeneric({
    Key? key,
    required this.mainText,
    this.address,
    this.leadingIcon,
    this.trailingIcon,
    this.sizeTitle = 2.5,
    this.sizeSubTitle = 1.5,
    this.typeVehicle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: leadingIcon,
      title: SizedBox(
        width: double.infinity,
        child: CustomText(
          text: mainText,
          fontSize: sizeTitle,
          isBold: true,
          textColor: const Color.fromARGB(255, 0, 48, 135),
          textAlign: TextAlign.start,
          maxLines: 3,
        ),
      ),
      trailing: trailingIcon,
      subtitle: address != null
          ? CustomText(
              text: address!,
              fontSize: sizeSubTitle,
              isBold: false,
              textColor: const Color.fromARGB(255, 0, 48, 135),
            )
          : null,
    );
  }
}
