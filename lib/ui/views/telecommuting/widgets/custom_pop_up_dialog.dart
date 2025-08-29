import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Clase `RoundPopupDialog`.
///
/// Este widget representa un diálogo emergente con esquinas redondeadas que puede expandirse o contraerse.
///
/// ### Características:
/// - Incluye un encabezado, cuerpo y detalles opcionales.
/// - Permite expandir o contraer el diálogo mediante gestos de deslizamiento vertical.
/// - Incluye un botón de acción personalizable.
///

class RoundPopupDialog extends StatefulWidget {
  final Widget? header;
  final Widget? body;
  final Widget? details;
  final VoidCallback? onPressed;

  const RoundPopupDialog({
    Key? key,
    this.header,
    this.body,
    this.details,
    this.onPressed,
  }) : super(key: key);

  @override
  State<RoundPopupDialog> createState() => _RoundPopupDialogState();
}

class _RoundPopupDialogState extends State<RoundPopupDialog> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final maxHeight = MediaQuery.of(context).size.height * 0.8;
    final maxWidth = MediaQuery.of(context).size.width * 0.9;
    const minHeight = 322.0;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(10),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: <Widget>[
          GestureDetector(
            onVerticalDragUpdate: (details) {
              if (details.primaryDelta! < -2 && !_expanded) {
                setState(() {
                  _expanded = true;
                });
              } else if (details.primaryDelta! > 2 && _expanded) {
                setState(() {
                  _expanded = false;
                });
              }
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              constraints: BoxConstraints(
                maxWidth: maxWidth,
                maxHeight: _expanded ? maxHeight : minHeight,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                color: Colors.white,
              ),
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 12, right: 12, top: 8),
                    ),
                    widget.header ?? const SizedBox.shrink(),
                    widget.body ?? const SizedBox.shrink(),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: 250,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _expanded = !_expanded;
                          });
                        },
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize
                                .min, // Ajusta el tamaño al contenido
                            children: [
                              Flexible(
                                // Permite que el texto se ajuste correctamente
                                child: CustomText(
                                  text: AppLocalizations.of(context)!
                                      .indicatorsforremotework,
                                  fontSize: 1.5,
                                  textColor:
                                      const Color.fromARGB(255, 254, 80, 0),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              const SizedBox(
                                  width: 1), // Espacio entre texto e ícono
                              Icon(
                                _expanded
                                    ? Icons.keyboard_arrow_up
                                    : Icons.keyboard_arrow_down,
                                color: Colors.orange,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Visibility(
                      visible: _expanded,
                      child: widget.details ?? const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: _expanded ? null : 265,
            bottom: _expanded ? -65 : null,
            child: GestureDetector(
              key: const Key('custom_pop_up_on_pressed'),
              behavior: HitTestBehavior.translucent,
              onTap: widget.onPressed,
              child: InkWell(
                onTap: widget
                    .onPressed, // Para mantener el efecto de tinta de InkWell
                child: SvgPicture.asset(
                  'assets/icons/Solid_check_55.svg',
                  height: 100,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
