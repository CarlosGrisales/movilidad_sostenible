import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

import '../../../models/employees/user_campaigns_model.dart';
import 'widgets/custom_list_tile_redeem_points.dart';
import '../../widgets/custom_text_style.dart';

/// Clase `CampaignDetails`.
///
/// Este widget muestra los detalles de una campaña, incluyendo información sobre los puntos acumulados, progreso, y premios disponibles para redimir.
///
/// ### Características:
/// - Muestra información detallada de la campaña, como nombre, ubicación, puntos acumulados y redimidos.
/// - Indica el progreso de los puntos acumulados mediante una barra de progreso.
/// - Lista los premios disponibles para redimir con sus respectivos puntos requeridos.
/// - Cambia el color de la tarjeta si la campaña ha finalizado.
///
/// ### Parámetros:
/// - **`score`**: Información de la campaña del usuario.
/// - **`errorMessages`**: Mensajes de error relacionados con la campaña.
/// - **`startDateCampaign`**: Fecha de inicio de la campaña.
/// - **`endDateCampaign`**: Fecha de finalización de la campaña.
/// - **`endPointsRedemption`**: Fecha límite para redimir puntos.
/// - **`showButtonRedeem`**: Indica si se debe mostrar el botón de redimir.
///
/// ### Métodos principales:
/// - **`build`**: Construye la interfaz de usuario con los detalles de la campaña y la lista de premios.
class CampaignDetails extends StatefulWidget {
  /// Información de la campaña del usuario.
  final UserCampaign score;

  /// Mensajes de error relacionados con la campaña.
  final ExceptionDetails errorMessages;

  /// Fecha de inicio de la campaña.
  final String startDateCampaign;

  /// Fecha de finalización de la campaña.
  final String endDateCampaign;

  /// Fecha límite para redimir puntos.
  final String endPointsRedemption;

  /// Indica si se debe mostrar el botón de redimir.
  final bool showButtonRedeem;

  /// Constructor de la clase `CampaignDetails`.
  const CampaignDetails({
    super.key,
    required this.score,
    required this.errorMessages,
    required this.startDateCampaign,
    required this.endDateCampaign,
    required this.endPointsRedemption,
    required this.showButtonRedeem,
  });

  @override
  State<CampaignDetails> createState() => _CampaignDetailsState();
}

class _CampaignDetailsState extends State<CampaignDetails> {
  late Color cardColor = Colors.blue;
  DateFormat format = DateFormat("dd/MM/yyyy HH:mm:ss");
  bool isCampaignEnd = false;

  @override
  Widget build(BuildContext context) {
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
      }
    } else {
      cardColor = Colors.blue;
    }

    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        centerTitle: true,
        title: CustomText(
          text: AppLocalizations.of(context)!
              .custom_list_tile_redeem_points_appbar_text,
          fontSize: 2.3,
          isBold: true,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: const Icon(
            Icons.arrow_back,
            color: Color(0xFF003087),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                        width: 35,
                        height: 35,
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
                            visible: !isCampaignRegular,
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
                            height: 5,
                          ),
                          Visibility(
                            visible: !isCampaignRegular,
                            child: Row(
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
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ],
            ),
            const SizedBox(
              height: 40,
            ),
            CustomText(
              text: AppLocalizations.of(context)!
                  .custom_list_tile_redeem_points_title_text,
              fontSize: 1.7,
              isBold: true,
            ),
            const SizedBox(
              height: 20,
            ),
            Expanded(
              child: ListView.builder(
                  itemCount: widget.score.campaign.awards.length,
                  itemBuilder: (BuildContext context, int index) {
                    return TileRedeemPoints(
                      awardDescription:
                          widget.score.campaign.awards[index].description,
                      points:
                          widget.score.campaign.awards[index].pointsRequired,
                      buttonStateName: AppLocalizations.of(context)!
                          .campaign_details_view_button_redeem_text,
                      campaignId: widget.score.campaign.campaignId,
                      awardId: widget.score.campaign.awards[index].id,
                      showButtonRedeem: widget.showButtonRedeem,
                      errorMessages: widget.errorMessages,
                      userPoints: totalAccumulatedPoints,
                      canRedeem: widget.score.canRedeemAward,
                    );
                  }),
            )
          ],
        ),
      ),
    );
  }
}
