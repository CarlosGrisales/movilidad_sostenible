import 'package:appimotion_plus/ui/views/points/campaing_details_view.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import '../../../../models/employees/user_campaigns_model.dart';

/// Clase `CardCampaignPoints`.
///
/// Este widget muestra una tarjeta personalizada para campañas de puntos, con detalles como el nombre de la campaña, puntos acumulados, progreso, y fechas relevantes.
///
/// ### Características:
/// - Muestra información detallada de la campaña, incluyendo nombre, ubicación, puntos acumulados y redimidos.
/// - Indica el progreso de los puntos acumulados mediante una barra de progreso.
/// - Cambia el color de la tarjeta si la campaña ha finalizado.
/// - Navega a una vista de detalles de la campaña al hacer clic en la tarjeta.
///
/// ### Métodos principales:
/// - **`build`**: Construye la interfaz de usuario de la tarjeta de campaña.
///
/// ### Parámetros:
/// - **`score`**: Información de la campaña del usuario.
/// - **`errorMessages`**: Detalles de errores relacionados con la campaña.
/// - **`startDateCampaign`**: Fecha de inicio de la campaña.
/// - **`endDateCampaign`**: Fecha de finalización de la campaña.
/// - **`endPointsRedemption`**: Fecha límite para redimir puntos.
/// - **`onCampaignDetailsPop`**: Callback que se ejecuta al cerrar la vista de detalles de la campaña.
class CardCampaignPoints extends StatefulWidget {
  /// Información de la campaña del usuario.
  final UserCampaign score;

  /// Detalles de errores relacionados con la campaña.
  final ExceptionDetails errorMessages;

  /// Fecha de inicio de la campaña.
  final String startDateCampaign;

  /// Fecha de finalización de la campaña.
  final String endDateCampaign;

  /// Fecha límite para redimir puntos.
  final String endPointsRedemption;

  /// Callback que se ejecuta al cerrar la vista de detalles de la campaña.
  final VoidCallback onCampaignDetailsPop;

  /// Constructor de la clase `CardCampaignPoints`.
  const CardCampaignPoints({
    Key? key,
    required this.score,
    required this.errorMessages,
    required this.startDateCampaign,
    required this.endDateCampaign,
    required this.endPointsRedemption,
    required this.onCampaignDetailsPop,
  }) : super(key: key);

  @override
  State<CardCampaignPoints> createState() => _CardCampaignPointsState();
}

class _CardCampaignPointsState extends State<CardCampaignPoints> {
  @override
  Widget build(BuildContext context) {
    late Color cardColor = Colors.blue;
    DateFormat format = DateFormat("dd/MM/yyyy HH:mm:ss");
    bool isCampaignEnd = false;

    final bool isCampaignRedemption =
        widget.score.isCampaignRedemption == null ? false : true;
    final bool isCampaignRegular =
        widget.score.isCampaignRegular == null ? false : true;

    DateTime parsedDate = format.parse(widget.score.campaign.dateEndCampaign);

    final double maxPoints =
        widget.score.accumulatedPoints; // Valor máximo de puntos
    final double currentPoints =
        widget.score.accumulatedPointsRedemption; // Puntos actuales
    final totalAccumulatedPoints =
        widget.score.pointsAvailable ?? widget.score.accumulatedPoints;

    if (isCampaignRedemption) {
      if (DateTime.now().isAfter(parsedDate) ||
          !widget.score.campaign.isActive) {
        isCampaignEnd = true;
        cardColor = const Color(0xFFBBC1D5);
      } else {
        cardColor = Colors.blue;
      }
    } else if (isCampaignRegular) {
      return CardCampaignRegular(
        score: widget.score,
        startDateCampaign: widget.startDateCampaign,
        endDateCampaign: widget.endDateCampaign,
        endPointsRedemption: widget.endPointsRedemption,
        errorMessages: widget.errorMessages,
      );
    } else {
      return CardCampaignDefault(
          score: widget.score,
          startDateCampaign: widget.startDateCampaign,
          endDateCampaign: widget.endDateCampaign,
          endPointsRedemption: widget.endPointsRedemption);
    }

    return GestureDetector(
      onTap: () async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CampaignDetails(
              score: widget.score,
              startDateCampaign: widget.startDateCampaign,
              endDateCampaign: widget.endDateCampaign,
              endPointsRedemption: widget.endPointsRedemption,
              errorMessages: widget.errorMessages,
              showButtonRedeem: true,
            ),
          ),
        );

        if (result == true) {
          widget.onCampaignDetailsPop();
        }
      },
      child: Card.outlined(
        surfaceTintColor: Colors.white,
        margin: const EdgeInsets.only(left: 30, right: 30, top: 10),
        elevation: 7,
        shape: RoundedRectangleBorder(
            side: BorderSide(color: cardColor),
            borderRadius: BorderRadius.circular(40)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: cardColor,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.star_border_rounded,
                        color: Colors.white,
                      )),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.score.campaign.campaignName,
                          fontSize: 1.9,
                          maxLines: 2,
                          isBold: true,
                        ),
                        CustomText(
                          text:
                              '${widget.score.campaign.campaignZone.country}, ${widget.score.campaign.campaignZone.countryState.state}, ${widget.score.campaign.campaignZone.countryState.cities.cityName}',
                          fontSize: 1.2,
                          textColor: Colors.grey,
                        ),
                        CustomText(
                          text:
                              "$totalAccumulatedPoints ${AppLocalizations.of(context)!.custom_card_campaign_available_points_text}",
                          fontSize: 2.1,
                          textColor: Colors.blue,
                          isBold: true,
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Visibility(
                          visible: !isCampaignEnd,
                          child: Column(
                            children: [
                              LinearProgressIndicator(
                                  value: maxPoints > 0
                                      ? currentPoints / maxPoints
                                      : 0, // Progreso
                                  minHeight: 5,
                                  color: Colors.deepOrange,
                                  backgroundColor: Colors.blue,
                                  borderRadius: BorderRadius.circular(20)),
                              const SizedBox(
                                height: 3,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    children: [
                                      CustomText(
                                        text:
                                            '${widget.score.accumulatedPointsRedemption} ${AppLocalizations.of(context)!.global_points_text}',
                                        fontSize: 1.3,
                                        textColor: Colors.deepOrange,
                                        isBold: true,
                                      ),
                                      CustomText(
                                        text: AppLocalizations.of(context)!
                                            .custom_card_campaign_points_redeemed_text,
                                        fontSize: 1.3,
                                        textColor: Colors.deepOrange,
                                      ),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      CustomText(
                                        text:
                                            '${widget.score.accumulatedPoints} ${AppLocalizations.of(context)!.global_points_text}',
                                        fontSize: 1.3,
                                        isBold: true,
                                      ),
                                      CustomText(
                                        text: AppLocalizations.of(context)!
                                            .custom_card_campaign_points_accumulated_text,
                                        fontSize: 1.3,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            const Icon(
                              CupertinoIcons.calendar,
                              size: 20,
                              color: Colors.blue,
                            ),
                            const SizedBox(width: 5),
                            CustomText(
                              text: isCampaignEnd
                                  ? AppLocalizations.of(context)!
                                      .custom_card_campaign_points_campaign_ended_text
                                  : AppLocalizations.of(context)!
                                      .custom_card_campaign_points_dates_text(
                                          widget.endDateCampaign,
                                          widget.startDateCampaign),
                              maxLines: 2,
                              fontSize: 1.6,
                            )
                          ],
                        ),
                        const SizedBox(
                          height: 7,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              CupertinoIcons.gift,
                              size: 20,
                              color: Colors.blue,
                            ),
                            const SizedBox(width: 5),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  text: AppLocalizations.of(context)!
                                      .custom_card_campaign_points_redeem_text,
                                  fontSize: 1.6,
                                ),
                                CustomText(
                                  text: widget.endPointsRedemption,
                                  textColor: const Color(0xFF0099FF),
                                  fontSize: 1.6,
                                  isBold: true,
                                ),
                              ],
                            )
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Card for campaign Default
class CardCampaignRegular extends StatelessWidget {
  const CardCampaignRegular(
      {Key? key,
      required this.score,
      required this.startDateCampaign,
      required this.endDateCampaign,
      required this.endPointsRedemption,
      required this.errorMessages})
      : super(key: key);

  final UserCampaign score;
  final String startDateCampaign;
  final String endDateCampaign;
  final String endPointsRedemption;
  final ExceptionDetails errorMessages;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => CampaignDetails(
                    score: score,
                    startDateCampaign: startDateCampaign,
                    endDateCampaign: endDateCampaign,
                    endPointsRedemption: endPointsRedemption,
                    errorMessages: errorMessages,
                    showButtonRedeem: false,
                  ))),
      child: Card.outlined(
        surfaceTintColor: Colors.white,
        margin: const EdgeInsets.only(left: 30, right: 30, top: 10),
        elevation: 7,
        shape: RoundedRectangleBorder(
            side: const BorderSide(color: Colors.blue),
            borderRadius: BorderRadius.circular(40)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                      width: 35,
                      height: 35,
                      decoration: const BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.star_border_rounded,
                        color: Colors.white,
                      )),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: score.campaign.campaignName,
                          fontSize: 1.9,
                          maxLines: 2,
                          isBold: true,
                        ),
                        CustomText(
                          text:
                              '${score.campaign.campaignZone.country}, ${score.campaign.campaignZone.countryState.state}, ${score.campaign.campaignZone.countryState.cities.cityName}',
                          fontSize: 1.2,
                          textColor: Colors.grey,
                        ),
                        CustomText(
                          text:
                              "${score.accumulatedPoints} ${AppLocalizations.of(context)!.custom_card_campaign_available_points_text}",
                          fontSize: 2.1,
                          textColor: Colors.blue,
                          isBold: true,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            const Icon(
                              CupertinoIcons.calendar,
                              size: 20,
                              color: Colors.blue,
                            ),
                            const SizedBox(width: 5),
                            CustomText(
                              text: AppLocalizations.of(context)!
                                  .custom_card_campaign_points_dates_text(
                                      endDateCampaign, startDateCampaign),
                              maxLines: 2,
                              fontSize: 1.6,
                            )
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Clase `CardCampaignDefault`.
///
/// Este widget muestra una tarjeta predeterminada para campañas de puntos que no tienen un tipo específico asignado.
///
/// ### Características:
/// - Muestra el nombre de la campaña y los puntos acumulados.
/// - Utiliza un diseño simple con un color rojo para indicar que es una campaña predeterminada.
///
/// ### Parámetros:
/// - **`score`**: Información de la campaña del usuario.
/// - **`startDateCampaign`**: Fecha de inicio de la campaña.
/// - **`endDateCampaign`**: Fecha de finalización de la campaña.
/// - **`endPointsRedemption`**: Fecha límite para redimir puntos.
///
/// ### Métodos principales:
/// - **`build`**: Construye la interfaz de usuario de la tarjeta predeterminada.
class CardCampaignDefault extends StatelessWidget {
  /// Información de la campaña del usuario.
  final UserCampaign score;

  /// Fecha de inicio de la campaña.
  final String startDateCampaign;

  /// Fecha de finalización de la campaña.
  final String endDateCampaign;

  /// Fecha límite para redimir puntos.
  final String endPointsRedemption;

  /// Constructor de la clase `CardCampaignDefault`.
  const CardCampaignDefault({
    Key? key,
    required this.score,
    required this.startDateCampaign,
    required this.endDateCampaign,
    required this.endPointsRedemption,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      surfaceTintColor: Colors.white,
      margin: const EdgeInsets.only(left: 30, right: 30, top: 10),
      elevation: 7,
      shape: RoundedRectangleBorder(
          side: const BorderSide(color: Colors.red),
          borderRadius: BorderRadius.circular(40)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                    width: 35,
                    height: 35,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.star_border_rounded,
                      color: Colors.white,
                    )),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: score.campaign.campaignName,
                        fontSize: 1.9,
                        maxLines: 2,
                        isBold: true,
                      ),
                      CustomText(
                        text:
                            "${score.accumulatedPoints} ${AppLocalizations.of(context)!.custom_card_campaign_available_points_text}",
                        fontSize: 2.1,
                        textColor: Colors.blue,
                        isBold: true,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
