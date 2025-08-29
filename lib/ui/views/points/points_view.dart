import 'package:appimotion_plus/controllers/employees/points_controller.dart';
import 'package:appimotion_plus/models/employees/user_campaigns_model.dart';
import 'package:appimotion_plus/utils/helpers/hours_centralizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'widgets/custom_card_campaign_points.dart';
import '../../widgets/custom_text_style.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Clase `PointScreen`.
///
/// Este widget muestra la pantalla principal de puntos del usuario, incluyendo las campañas disponibles y sus detalles.
///
/// ### Características:
/// - Recupera las campañas del usuario desde un controlador.
/// - Muestra una lista de campañas con detalles como fechas y puntos acumulados.
/// - Permite refrescar los datos mediante un `RefreshIndicator`.
/// - Muestra un mensaje si no hay campañas disponibles.
///
/// ### Métodos principales:
/// - **`initState`**: Inicializa el controlador y recupera los datos de las campañas.
/// - **`_refreshData`**: Recupera los datos actualizados de las campañas.
/// - **`build`**: Construye la interfaz de usuario con la lista de campañas o un mensaje vacío.
///
/// ### Métodos auxiliares:
/// - **`_buildEmptyCampaignView`**: Construye la vista cuando no hay campañas disponibles.
/// - **`_buildCampaignListView`**: Construye la lista de campañas.
/// - **`_buildCampaignCard`**: Construye una tarjeta para cada campaña.
///
/// ### Parámetros:
/// - Este widget no recibe parámetros adicionales.
class PointScreen extends ConsumerStatefulWidget {
  /// Constructor de la clase `PointScreen`.
  const PointScreen({super.key});

  @override
  ConsumerState<PointScreen> createState() => _PointScreenState();
}

class _PointScreenState extends ConsumerState<PointScreen> {
  late final PointsController _pointsController;
  CampaignData? _campaignData;

  @override
  void initState() {
    super.initState();
    _pointsController = ref.read(pointsControllerProvider);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _refreshData();
    });
  }

  Future<void> _refreshData() async {
    final updatedCampaignData =
        await _pointsController.getUserCampaignsController();
    if (updatedCampaignData != null) {
      setState(() {
        _campaignData = updatedCampaignData;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final campaigns = _campaignData?.campaigns ?? [];
    final localization = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: CustomText(
          text: localization.mypoints,
          fontSize: 2.5,
          textAlign: TextAlign.center,
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: campaigns.isEmpty
          ? _buildEmptyCampaignView(localization)
          : _buildCampaignListView(localization, campaigns),
    );
  }

  Widget _buildEmptyCampaignView(AppLocalizations localization) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Center(
        child: CustomText(
          text: localization.points_view_error_load_campaigns_text,
          fontSize: 1.7,
          maxLines: 3,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  // 👇 Corregido el tipo de lista a List<UserCampaign>
  Widget _buildCampaignListView(
      AppLocalizations localization, List<UserCampaign> campaigns) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20),
          child: CustomText(
            text: localization.points_view_campaign_title_text,
            fontSize: 2.3,
            isBold: true,
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: _refreshData,
            child: ListView.builder(
              itemCount: campaigns.length,
              itemBuilder: (context, index) {
                final campaignData = campaigns[index];
                return _buildCampaignCard(campaignData);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCampaignCard(UserCampaign campaignData) {
    final campaign = campaignData.campaign;
    final localization = AppLocalizations.of(context)!.localeName;

    final startDate = HoursCentralization.formatDateWithDayAndMonth(
      campaign.dateStartCampaign,
      false,
      deviceLanguage: localization,
    );
    final endDate = HoursCentralization.formatDateWithDayAndMonth(
      campaign.dateEndCampaign,
      false,
      deviceLanguage: localization,
    );
    final endRedemptionDate = HoursCentralization.formatDateWithDayAndMonth(
      campaign.dateEndRedemption,
      true,
      deviceLanguage: localization,
    );

    return CardCampaignPoints(
      score: campaignData,
      startDateCampaign: startDate,
      endDateCampaign: endDate,
      endPointsRedemption: endRedemptionDate,
      errorMessages: _campaignData!.exceptionDetails,
      onCampaignDetailsPop: _refreshData,
    );
  }
}
