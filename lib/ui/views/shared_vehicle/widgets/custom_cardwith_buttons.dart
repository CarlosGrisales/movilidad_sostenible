import 'package:appimotion_plus/controllers/routes/trip_shared_controller.dart';
import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Clase `CustomCardWithButtons`.
///
/// Este widget muestra una tarjeta personalizada con botones y texto.
///
/// ### Características:
/// - Muestra un título principal, un subtítulo y una dirección.
/// - Incluye botones personalizados con diferentes tipos de acciones.
/// - Admite personalización de tamaño, colores y estilos.
///
/// ### Parámetros:
/// - **`mainTitle`**: Título principal de la tarjeta.
/// - **`subtitle`**: Subtítulo de la tarjeta.
/// - **`addres`**: Dirección mostrada en la tarjeta.
/// - **`buttontype`**: Tipo de botón (por defecto es 3).
/// - **`width`**: Ancho de la tarjeta (por defecto es 300).
/// - **`height`**: Altura de la tarjeta (por defecto es 260).
/// - **`fontSizeSub`**: Tamaño de fuente del subtítulo (por defecto es 1.5).
/// - **`colorIcon`**: Color del ícono (por defecto es gris).
/// - **`iconLending`**: Indica si se muestra un ícono de préstamo.
/// - **`userId`**: Identificador del usuario.
/// - **`tripSharedId`**: Identificador del viaje compartido.
/// - **`state`**: Estado opcional del viaje.

class CustomCardWithButtons extends ConsumerStatefulWidget {
  final int buttontype;
  final double width;
  final double height;
  final bool iconLending;
  final double fontSizeSub;
  final String mainTitle;
  final String subtitle;
  final String addres;
  final Color colorIcon;
  final String userId;
  final String tripSharedId;
  final String? state;

  const CustomCardWithButtons(
      {Key? key,
      required this.mainTitle,
      required this.subtitle,
      required this.addres,
      this.buttontype = 3,
      this.width = 300,
      this.height = 260,
      this.fontSizeSub = 1.5,
      this.colorIcon = Colors.grey,
      required this.iconLending,
      required this.userId,
      required this.tripSharedId,
      this.state})
      : super(key: key);

  @override
  ConsumerState<CustomCardWithButtons> createState() =>
      _CustomCardWithButtonsState();
}

class _CustomCardWithButtonsState extends ConsumerState<CustomCardWithButtons> {
  late final SharedTripController _tripController;

  @override
  void initState() {
    super.initState();
    _tripController = ref.read(sharedTripControllerProvider);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          _buildCardContent(),
          if (widget.buttontype == 1) _buttonBody1(context),
          if (widget.buttontype == 2) _buttonBody1_2(context),
          if (widget.buttontype == 3)
            _buttonBody2(
                context, widget.tripSharedId, widget.userId, widget.state),
        ],
      ),
    );
  }

  Widget _buildCardContent() {
    return Card(
      margin: const EdgeInsets.only(bottom: 60),
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.blue, width: 1),
        borderRadius: BorderRadius.circular(45),
      ),
      elevation: 6,
      child: Container(
        alignment: Alignment.topLeft,
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.blue, width: 1),
          borderRadius: BorderRadius.circular(45),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipOval(
                child: Image.asset(
                  "assets/images/perfil.png",
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: widget.mainTitle,
                      isBold: true,
                      fontSize: 2.6,
                      textAlign: TextAlign.left,
                    ),
                    CustomText(
                      text: widget.subtitle,
                      fontSize: widget.fontSizeSub,
                      textAlign: TextAlign.start,
                    ),
                    CustomText(
                      text: widget.addres,
                      fontSize: widget.fontSizeSub,
                      maxLines: 2,
                      textAlign: TextAlign.start,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buttonBody1(BuildContext context) {
    final responsive = Responsive.fromContext(context);
    return Positioned(
      top: responsive.hp(9),
      child: CustomIconButtonImg(
        size: responsive.wp(21),
        onPressed: () {},
        svgPath: 'assets/icons/Solid_cancel_55.svg',
      ),
    );
  }

  Widget _buttonBody1_2(BuildContext context) {
    final responsive = Responsive.fromContext(context);
    return Positioned(
      top: responsive.wp(33),
      right: responsive.hp(6),
      child: GestureDetector(
        onTap: () {},
        child: Container(
          alignment: Alignment.center,
          width: responsive.wp(40),
          height: responsive.hp(6),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 0, 48, 135),
            borderRadius: BorderRadius.circular(45),
          ),
          child: const CustomText(
            text: "Ver solicitudes",
            fontSize: 2,
            textAlign: TextAlign.center,
            textColor: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buttonBody2(
      BuildContext context, String tripSharedId, String userId, String? state) {
    final responsive = Responsive.fromContext(context);
    double buttonTop = responsive.hp(13);
    double buttonLeft = responsive.wp(22);
    double buttonRight = responsive.wp(20);
    double textTop = responsive.hp(12);
    double textLeft = responsive.wp(25);
    double textRight = responsive.wp(25);

    if (state == "Aprobada") {
      buttonLeft = (responsive.wp(50) - (responsive.wp(22) / 2));
      textLeft = (responsive.wp(53) - (responsive.wp(22) / 2));
    }

    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Positioned(
          top: textTop,
          left: textLeft,
          child: CustomText(
            isBold: true,
            text: AppLocalizations.of(context)!.reject,
            fontSize: 1.5,
            textColor: const Color.fromARGB(255, 57, 56, 56),
            textAlign: TextAlign.center,
          ),
        ),
        Positioned(
          top: buttonTop,
          left: buttonLeft,
          child: CustomIconButtonImg(
            size: responsive.wp(22),
            onPressed: () async {
              final succes = await _tripController.rejectUserRequestController(
                  userId, tripSharedId);
              if (succes) {
                Navigator.pop(context);
              }
            },
            svgPath: 'assets/icons/Solid_cancel_55.svg',
          ),
        ),
        Positioned(
          top: textTop,
          right: textRight,
          child: Visibility(
            visible: state == "Pendiente",
            child: CustomText(
              isBold: true,
              text: AppLocalizations.of(context)!.accept,
              fontSize: 1.5,
              textColor: const Color.fromARGB(255, 57, 56, 56),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        Positioned(
          top: buttonTop,
          right: buttonRight,
          child: Visibility(
            visible: state == "Pendiente",
            child: CustomIconButtonImg(
              size: responsive.wp(22),
              onPressed: () async {
                final response = await _tripController
                    .acceptUserRequestController(tripSharedId, userId);
                if (response == true) {
                  Navigator.pop(context);
                }
              },
              svgPath: 'assets/icons/Solid_check_55.svg',
            ),
          ),
        ),
      ],
    );
  }
}
