import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/views/telecommuting/remote_work_list.dart';
import 'package:appimotion_plus/ui/views/telecommuting/remote_work_report.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Clase `RemoteWork`.
///
/// Este widget representa la pantalla principal de teletrabajo, permitiendo al usuario navegar a la lista de reportes o reportar un nuevo teletrabajo.
///
/// ### Características:
/// - Muestra un ícono representativo de teletrabajo.
/// - Incluye un botón para ver la lista de reportes de teletrabajo.
/// - Incluye un botón para reportar un nuevo teletrabajo.
///

class RemoteWork extends StatelessWidget {
  const RemoteWork({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: screenHeight * 0.2),
            Container(
              width: 0.15 * MediaQuery.of(context).size.width,
              height: 0.15 * MediaQuery.of(context).size.width,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue,
              ),
              child: Center(
                child: SvgPicture.asset(
                  'assets/icons/Telecommuting.svg',
                  width: 0.1 * MediaQuery.of(context).size.width,
                  height: 0.09 * MediaQuery.of(context).size.width,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            CustomText(
              text: AppLocalizations.of(context)!.remote_work_title_text,
              fontSize: 3.0,
              textColor: const Color(0xFF0099FF),
            ),
            const Spacer(),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const RemoteWorkList()),
                );
              },
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.remove_red_eye,
                      color: Color(0xFF0099FF),
                    ),
                    const SizedBox(width: 5),
                    CustomText(
                      text: AppLocalizations.of(context)!
                          .remote_work_watch_telecommuting_text,
                      fontSize: 1.5,
                      textColor: const Color(0xFF0099FF),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              height: screenHeight * 0.05,
              width: 0.8 * MediaQuery.of(context).size.width,
              child: ElevatedButton(
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RemoteWorkReport(),
                    ),
                  );
                },
                style: ButtonStyle(
                  backgroundColor:
                      WidgetStateProperty.all<Color>(const Color(0xFF003087)),
                ),
                child: CustomText(
                  text: AppLocalizations.of(context)!
                      .remote_work_working_remotely_today_text,
                  fontSize: 2.0,
                  textColor: Colors.white,
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.3),
          ],
        ),
      ),
    );
  }
}
