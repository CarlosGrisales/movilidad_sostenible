import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/full_screen_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import '../../../../controllers/controllers.dart';
import '../../../../controllers/employees/user_controller.dart';
import '../../../../controllers/preferences/user_data_prefs.dart';
import '../../../../models/manegement/get_user_model.dart';
import '../../star_trip/navigation_bar_view.dart';

/// Clase `RoundPopup3`.
///
/// Este widget personalizado representa un cuadro de diálogo redondeado con contenido dinámico.
/// Es útil para mostrar encabezados, cuerpos y detalles adicionales con la opción de expandir o contraer.
///
/// ### Características:
/// - Muestra un encabezado (`header`), un cuerpo (`body`) y detalles adicionales (`details`).
/// - Admite la expansión para mostrar más contenido.
/// - Incluye un botón de acción en la parte inferior.
/// - Utiliza un diseño limpio y estilizado con bordes redondeados.
///
/// ### Parámetros:
/// - **`header`**: Widget que se mostrará como encabezado (opcional).
/// - **`headerheight`**: Altura del encabezado (opcional).
/// - **`headerwidth`**: Ancho del encabezado (opcional).
/// - **`body`**: Widget que se mostrará como cuerpo (opcional).
/// - **`bodyheight`**: Altura del cuerpo (opcional).
/// - **`bodywidth`**: Ancho del cuerpo (opcional).
/// - **`details`**: Widget que se mostrará como detalles adicionales (opcional).
/// - **`detailsheight`**: Altura de los detalles (opcional).
/// - **`detailswidth`**: Ancho de los detalles (opcional).
/// - **`showExpanded`**: Indica si se debe mostrar la opción de expandir o contraer (obligatorio).
class RoundPopup3 extends ConsumerStatefulWidget {
  /// Widget que se mostrará como encabezado.
  final Widget? header;

  /// Altura del encabezado.
  final double? headerheight;

  /// Ancho del encabezado.
  final double? headerwidth;

  /// Widget que se mostrará como cuerpo.
  final Widget? body;

  /// Altura del cuerpo.
  final double? bodyheight;

  /// Ancho del cuerpo.
  final double? bodywidth;

  /// Widget que se mostrará como detalles adicionales.
  final Widget? details;

  /// Altura de los detalles.
  final double? detailsheight;

  /// Ancho de los detalles.
  final double? detailswidth;

  /// Indica si se debe mostrar la opción de expandir o contraer.
  final bool showExpanded;

  /// Constructor de la clase `RoundPopup3`.
  ///
  /// ### Parámetros:
  /// - **`header`**: Encabezado (opcional).
  /// - **`headerheight`**: Altura del encabezado (opcional).
  /// - **`headerwidth`**: Ancho del encabezado (opcional).
  /// - **`body`**: Cuerpo (opcional).
  /// - **`bodyheight`**: Altura del cuerpo (opcional).
  /// - **`bodywidth`**: Ancho del cuerpo (opcional).
  /// - **`details`**: Detalles adicionales (opcional).
  /// - **`detailsheight`**: Altura de los detalles (opcional).
  /// - **`detailswidth`**: Ancho de los detalles (opcional).
  /// - **`showExpanded`**: Indica si se debe mostrar la opción de expandir o contraer (obligatorio).
  const RoundPopup3({
    Key? key,
    this.header,
    this.headerheight,
    this.headerwidth,
    this.body,
    this.bodyheight,
    this.bodywidth,
    this.details,
    this.detailsheight,
    this.detailswidth,
    required this.showExpanded,
  }) : super(key: key);

  @override
  ConsumerState<RoundPopup3> createState() => _RoundPopup3State();
}

class _RoundPopup3State extends ConsumerState<RoundPopup3> {
  /// Indica si el contenido está expandido.
  bool _expanded = false;

  /// Preferencias del usuario.
  final userDataPrefs = UserDataPrefs();

  /// Información del usuario.
  GetUserModel? getUser;

  /// Indica si los datos están cargando.
  bool _isLoading = true;

  /// Controlador de registro de usuario.
  late final RegisterUserController _registerEntraId;

  @override
  void initState() {
    super.initState();
    _registerEntraId = ref.read(registerUserControllerProvider);
    _initializeToken();
  }

  Future<void> _initializeToken() async {
    getUser = await _registerEntraId.getUserInfoController();
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(
        child: FullScreenLoader(),
      );
    }

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(10),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: <Widget>[
          Container(
            constraints: BoxConstraints(
              maxHeight: _expanded ? 500 : double.infinity,
            ),
            width: 350,
            height: _expanded ? double.infinity : 330,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              color: Colors.white,
            ),
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 12, right: 12, top: 8),
                ),
                SizedBox(
                  height: widget.headerheight,
                  width: widget.headerwidth,
                  child: widget.header,
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: widget.bodyheight,
                  width: widget.bodywidth,
                  child: widget.body,
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: widget.detailsheight,
                  width: widget.detailswidth,
                  child: widget.details,
                ),
                if (widget.showExpanded)
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _expanded = !_expanded;
                      });
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomText(
                          text: AppLocalizations.of(context)!
                              .detailsforyourreservation,
                          fontSize: 1.9,
                          textColor: const Color.fromARGB(255, 254, 80, 0),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          _expanded
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: Colors.orange,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          Positioned(
            top: _expanded ? null : 275,
            bottom: _expanded ? -55 : null,
            child: IconButton(
              onPressed: () {
                Navigator.pushNamed(context, NavigationBarView.routeName,
                    arguments: getUser!);
              },
              icon: SvgPicture.asset(
                'assets/icons/Solid_check_55.svg',
                height: 100,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
