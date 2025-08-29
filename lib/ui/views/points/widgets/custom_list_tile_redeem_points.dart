import 'package:appimotion_plus/ui/views/points/dialogs/redeem_points_dialog.dart';
import 'package:appimotion_plus/ui/views/points/providers/dialog_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/controllers/employees/award_controller.dart';
import 'package:appimotion_plus/models/employees/user_campaigns_model.dart';
import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/responsive.dart';

/// Clase `TileRedeemPoints`.
///
/// Este widget muestra una tarjeta personalizada para redimir puntos, con detalles como la descripción del premio, los puntos necesarios, y un botón para redimir.
///
/// ### Características:
/// - Muestra la descripción del premio y los puntos necesarios.
/// - Incluye un botón para redimir puntos si está habilitado.
/// - Abre un diálogo de confirmación al intentar redimir puntos.
///
/// ### Parámetros:
/// - **`awardDescription`**: Descripción del premio.
/// - **`points`**: Puntos necesarios para redimir el premio.
/// - **`buttonStateName`**: Texto del botón de redimir.
/// - **`awardId`**: Identificador del premio.
/// - **`campaignId`**: Identificador de la campaña.
/// - **`errorMessages`**: Mensajes de error relacionados con el canje.
/// - **`userPoints`**: Puntos disponibles del usuario.
/// - **`showButtonRedeem`**: Indica si se debe mostrar el botón de redimir.
/// - **`canRedeem`**: Indica si el usuario puede redimir el premio.
///
/// ### Métodos principales:
/// - **`build`**: Construye la interfaz de usuario de la tarjeta.
class TileRedeemPoints extends StatefulWidget {
  const TileRedeemPoints({
    Key? key,
    required this.awardDescription,
    required this.points,
    required this.buttonStateName,
    required this.awardId,
    required this.campaignId,
    required this.errorMessages,
    required this.userPoints,
    required this.showButtonRedeem,
    required this.canRedeem,
  }) : super(key: key);

  final String awardDescription;
  final double points;
  final String buttonStateName;
  final String awardId;
  final String campaignId;
  final ExceptionDetails errorMessages;
  final double userPoints;
  final bool showButtonRedeem;
  final bool canRedeem;

  @override
  State<TileRedeemPoints> createState() => _TileRedeemPointsState();
}

class _TileRedeemPointsState extends State<TileRedeemPoints> {
  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.grey),
        borderRadius: BorderRadius.circular(23),
      ),
      child: ListTile(
        title: CustomText(
          text: widget.awardDescription,
          fontSize: 1.6,
          textColor: Colors.black,
          maxLines: 5,
        ),
        subtitle: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            RichText(
              text: TextSpan(
                children: [
                  const WidgetSpan(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 2.0),
                      child:
                          Icon(Icons.star_border_rounded, color: Colors.blue),
                    ),
                    alignment: PlaceholderAlignment.middle,
                  ),
                  TextSpan(
                    text:
                        '${widget.points} ${AppLocalizations.of(context)!.global_points_text}',
                    style: const TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: 20,
              child: Visibility(
                visible: widget.showButtonRedeem,
                child: FilledButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return MyDialogPoints(
                          campaignId: widget.campaignId,
                          awardId: widget.awardId,
                          errorMessage: widget.errorMessages,
                          needPoints: widget.points,
                          userPoints: widget.userPoints,
                          canRedeem: widget.canRedeem,
                        );
                      },
                    );
                  },
                  child: CustomText(
                    text: widget.buttonStateName,
                    fontSize: 1.5,
                    textColor: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Clase `MyDialogPoints`.
///
/// Este widget muestra un diálogo de confirmación para redimir puntos, verificando si el usuario tiene suficientes puntos disponibles.
///
/// ### Características:
/// - Verifica si el usuario tiene suficientes puntos para redimir.
/// - Muestra mensajes de error si no se cumplen las condiciones.
/// - Ejecuta la acción de redimir puntos si es posible.
///
/// ### Parámetros:
/// - **`campaignId`**: Identificador de la campaña.
/// - **`awardId`**: Identificador del premio.
/// - **`errorMessage`**: Mensajes de error relacionados con el canje.
/// - **`needPoints`**: Puntos necesarios para redimir el premio.
/// - **`userPoints`**: Puntos disponibles del usuario.
/// - **`canRedeem`**: Indica si el usuario puede redimir el premio.
class MyDialogPoints extends ConsumerStatefulWidget {
  final VoidCallback? onYesPressed;
  final String campaignId;
  final String awardId;
  final ExceptionDetails errorMessage;
  final double needPoints;
  final double userPoints;
  final bool canRedeem;

  const MyDialogPoints(
      {super.key,
      this.onYesPressed,
      required this.campaignId,
      required this.awardId,
      required this.errorMessage,
      required this.needPoints,
      required this.canRedeem,
      required this.userPoints});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MyDialogPointsState();
}

class _MyDialogPointsState extends ConsumerState<MyDialogPoints> {
  late AwardController awardController;
  late RedeemPointsDialog redeemPointsDialog;

  @override
  void initState() {
    super.initState();
    awardController = ref.read(awardControllerProvider);
    redeemPointsDialog = ref.read(redeemPointsDialogProvider);
  }

  bool checkPoints() {
    return widget.userPoints >= widget.needPoints;
  }

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Dialog(
      backgroundColor: Colors.transparent,
      child: SizedBox(
        width: responsive.wp(20),
        height: responsive.hp(20),
        child: Stack(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                side: const BorderSide(
                    color: Color.fromARGB(255, 35, 167, 255), width: 2),
                borderRadius: BorderRadius.circular(45),
              ),
              elevation: 6,
              child: Container(
                width: responsive.wp(75),
                height: responsive.hp(35),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                      color: const Color.fromARGB(255, 35, 167, 255), width: 1),
                  borderRadius: BorderRadius.circular(45),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomText(
                      text: AppLocalizations.of(context)!
                          .custom_list_tile_redeem_points_dialog_text,
                      fontSize: 1.8,
                      maxLines: 4,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(
                      height: 60,
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: responsive.wp(8.5),
              bottom: responsive
                  .wp(-2), // Ajusta la posición vertical de los botones
              child: Row(
                children: [
                  Column(
                    children: [
                      const CustomText(
                        isBold: true,
                        text: 'No',
                        fontSize: 1.5,
                        textColor: Color.fromARGB(255, 148, 150, 149),
                        textAlign: TextAlign.center,
                      ),
                      CustomIconButtonImg(
                        key: const Key('cancel_button'),
                        size: responsive.wp(20),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        svgPath: 'assets/icons/Solid_cancel_55.svg',
                      ),
                    ],
                  ),
                  const SizedBox(width: 50),
                  Column(
                    children: [
                      CustomText(
                        isBold: true,
                        text: AppLocalizations.of(context)!.yes,
                        fontSize: 1.5,
                        textColor: const Color.fromARGB(255, 148, 150, 149),
                        textAlign: TextAlign.center,
                      ),
                      CustomIconButtonImg(
                        key: const Key('confirm_button'),
                        size: responsive.wp(20),
                        onPressed: () async {
                          if (!checkPoints()) {
                            redeemPointsDialog.prizeRedeemErrorDialog(
                                title: "¡Ups!",
                                description:
                                    widget.errorMessage.pointsNotAvailable);
                            return;
                          }
                          if (widget.canRedeem) {
                            await awardController.redeemAward(
                                widget.campaignId, widget.awardId);
                            return;
                          }

                          redeemPointsDialog.prizeRedeemErrorDialog(
                              title: "¡Ups!",
                              description:
                                  widget.errorMessage.maxRedemptionsReached);
                        },
                        svgPath: 'assets/icons/Solid_check_55.svg',
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
