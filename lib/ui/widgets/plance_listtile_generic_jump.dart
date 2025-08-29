import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';

/// Clase `PlanceListTileGenericJump`.
///
/// Este widget personalizado representa un elemento de lista genérico con opciones de personalización.
/// Es útil para mostrar información estructurada en una lista con íconos, texto principal y subtítulos.
///
/// ### Características:
/// - Muestra un texto principal (`mainText`) con estilo personalizado.
/// - Incluye un subtítulo opcional que combina la placa (`plate`) y el tipo de vehículo (`typeVehicule`).
/// - Admite íconos personalizados en las posiciones de inicio (`leadingIcon`) y fin (`trailingIcon`).
/// - Permite personalizar el tamaño del texto principal y del subtítulo.
/// - Admite personalización del color del texto.
///
/// ### Parámetros:
/// - **`mainText`**: Texto principal que se mostrará en el elemento de la lista (obligatorio).
/// - **`plate`**: Placa del vehículo que se mostrará en el subtítulo (opcional).
/// - **`typeVehicule`**: Tipo de vehículo que se mostrará en el subtítulo (opcional).
/// - **`leadingIcon`**: Widget que se mostrará al inicio del elemento de la lista (opcional).
/// - **`trailingIcon`**: Widget que se mostrará al final del elemento de la lista (opcional).
/// - **`sizeTitle`**: Tamaño del texto principal (opcional, por defecto `2.5`).
/// - **`sizeSubTitle`**: Tamaño del subtítulo (opcional, por defecto `1.6`).
/// - **`colorText`**: Color del texto principal y del subtítulo (opcional, por defecto azul oscuro).
class PlanceListTileGenericJump extends StatelessWidget {
  /// Texto principal que se mostrará en el elemento de la lista.
  final String mainText;

  /// Placa del vehículo que se mostrará en el subtítulo.
  final String? plate;

  /// Tipo de vehículo que se mostrará en el subtítulo.
  final String? typeVehicule;

  /// Widget que se mostrará al inicio del elemento de la lista.
  final Widget? leadingIcon;

  /// Widget que se mostrará al final del elemento de la lista.
  final Widget? trailingIcon;

  /// Tamaño del texto principal.
  final double sizeTitle;

  /// Tamaño del subtítulo.
  final double sizeSubTitle;

  /// Color del texto principal y del subtítulo.
  final Color colorText;

  /// Constructor de la clase `PlanceListTileGenericJump`.
  ///
  /// ### Parámetros:
  /// - **`mainText`**: Texto principal (obligatorio).
  /// - **`plate`**: Placa del vehículo (opcional).
  /// - **`typeVehicule`**: Tipo de vehículo (opcional).
  /// - **`leadingIcon`**: Ícono al inicio (opcional).
  /// - **`trailingIcon`**: Ícono al final (opcional).
  /// - **`sizeTitle`**: Tamaño del texto principal (opcional).
  /// - **`sizeSubTitle`**: Tamaño del subtítulo (opcional).
  /// - **`colorText`**: Color del texto (opcional).
  const PlanceListTileGenericJump({
    Key? key,
    required this.mainText,
    this.colorText = const Color.fromARGB(255, 0, 48, 135),
    this.plate,
    this.typeVehicule,
    this.leadingIcon,
    this.trailingIcon,
    this.sizeTitle = 2.5,
    this.sizeSubTitle = 1.6,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: leadingIcon,
      title: CustomText(
        text: mainText,
        fontSize: sizeTitle,
        isBold: true,
        textColor: colorText,
        textAlign: TextAlign.start,
      ),
      trailing: trailingIcon,
      subtitle: plate != null
          ? CustomText(
              text: "${plate!}" "${typeVehicule ?? ''}",
              fontSize: sizeSubTitle,
              isBold: false,
              textColor: colorText,
            )
          : null,
    );
  }
}
