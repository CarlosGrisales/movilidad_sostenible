import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

import '../../../utils/globals.dart';

/// Clase `ProcessingPersonalData`.
///
/// Este widget muestra una vista de WebView para cargar y mostrar la política de privacidad del usuario.
///
/// ### Características:
/// - Carga una URL específica para mostrar la política de privacidad.
/// - Soporta reproducción de medios en línea y ejecución de JavaScript.
/// - Maneja eventos de navegación, errores y cambios de URL.
/// - Bloquea la navegación a URLs específicas (por ejemplo, Facebook).
/// - Muestra mensajes desde JavaScript mediante un canal de comunicación.
///
/// ### Métodos principales:
/// - **`initState`**: Configura el controlador de WebView y sus parámetros.
/// - **`build`**: Construye la interfaz de usuario con un `WebViewWidget`.
///
/// ### Parámetros:
/// - Este widget no recibe parámetros adicionales.
class ProcessingPersonalData extends StatefulWidget {
  /// Constructor de la clase `ProcessingPersonalData`.
  const ProcessingPersonalData({super.key});

  @override
  State<ProcessingPersonalData> createState() => _ProcessingPersonalDataState();
}

class _ProcessingPersonalDataState extends State<ProcessingPersonalData> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    // #docregion platform_features
    late final PlatformWebViewControllerCreationParams params;
    if (WebViewPlatform.instance is WebKitWebViewPlatform) {
      params = WebKitWebViewControllerCreationParams(
        allowsInlineMediaPlayback: true,
        mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
      );
    } else {
      params = const PlatformWebViewControllerCreationParams();
    }

    final WebViewController controller =
        WebViewController.fromPlatformCreationParams(params);
    // #enddocregion platform_features

    controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            debugPrint('WebView is loading (progress : $progress%)');
          },
          onPageStarted: (String url) {
            debugPrint('Page started loading: $url');
          },
          onPageFinished: (String url) {
            debugPrint('Page finished loading: $url');
          },
          onWebResourceError: (WebResourceError error) {
            debugPrint('''
Page resource error:
  code: ${error.errorCode}
  description: ${error.description}
  errorType: ${error.errorType}
  isForMainFrame: ${error.isForMainFrame}
          ''');
          },
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith('https://www.facebook.com/')) {
              debugPrint('blocking navigation to ${request.url}');
              return NavigationDecision.prevent;
            }
            debugPrint('allowing navigation to ${request.url}');
            return NavigationDecision.navigate;
          },
          onHttpError: (HttpResponseError error) {
            debugPrint('Error occurred on page: ${error.response?.statusCode}');
          },
          onUrlChange: (UrlChange change) {
            debugPrint('url change to ${change.url}');
          },
        ),
      )
      ..addJavaScriptChannel(
        'Toaster',
        onMessageReceived: (JavaScriptMessage message) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(message.message)),
          );
        },
      )
      ..loadRequest(
          Uri.parse("${dotenv.env['webAdminUrl']!}auth/${deviceLanguage!}"));

    // #docregion platform_features
    if (controller.platform is AndroidWebViewController) {
      AndroidWebViewController.enableDebugging(true);
      (controller.platform as AndroidWebViewController)
          .setMediaPlaybackRequiresUserGesture(false);
    }
    // #enddocregion platform_features

    _controller = controller;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          foregroundColor: const Color(0xFF003087),
          backgroundColor: Colors.white,
          shadowColor: Colors.white,
          surfaceTintColor: Colors.white,
          centerTitle: true,
          title: CustomText(
            text: AppLocalizations.of(context)!.privacypolicy,
            fontSize: 2.5,
            isBold: true,
            textAlign: TextAlign.center,
          ),
          leading: IconButton(
            onPressed: () async {
              Navigator.of(context).pop(true);
            },
            icon: const Icon(
              Icons.arrow_back,
            ),
          ),
        ),
        body: WebViewWidget(controller: _controller));
  }
}
