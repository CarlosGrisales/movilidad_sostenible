/// Archivo principal de la aplicación appimotionplus.
///
/// Este archivo inicializa las configuraciones necesarias, como Firebase, dotenv y Riverpod,
/// y ejecuta la aplicación principal `MyApp`.

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:upgrader/upgrader.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/config/firebase/firebase_options.dart';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/config/firebase/firebase_messaging_handler.dart';
import 'package:appimotion_plus/config/l10n/l10n.dart';
import 'package:appimotion_plus/ui/widgets/full_screen_loader.dart';
import 'package:appimotion_plus/utils/app_theme.dart';
import 'package:appimotion_plus/utils/globals.dart';

/// Punto de entrada principal de la aplicación.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  await DefaultFirebaseOptions.initialize();
  await dotenv.load(fileName: "env/dotenv.env");
  //await LocalNotificationService.init();
  runApp(const ProviderScope(child: MyApp()));
}

/// Widget principal de la aplicación.
class MyApp extends ConsumerStatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  /// Método estático para acceder al estado de `_MyAppState`.
  static _MyAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>();

  @override
  _MyAppState createState() => _MyAppState();
}

/// Estado de la clase `MyApp`.
class _MyAppState extends ConsumerState<MyApp> {
  Locale? _locale;
  bool _isLoading = true;
  final UserDataPrefs userDataPrefs = UserDataPrefs();

  @override
  void initState() {
    super.initState();
    _initializeLocale();
  }

  /// Inicializa el idioma de la aplicación.
  void _initializeLocale() async {
    try {
      await clearCache(); // Limpia la caché al iniciar la app.
      _locale = await _getLocale();
      deviceLanguage = _locale!.languageCode;
    } catch (e) {
      debugPrint('Error al inicializar el idioma: $e');
    }
    setState(() {
      _isLoading = false;
    });
  }

  /// Obtiene el idioma guardado o el idioma del sistema.
  Future<Locale> _getLocale() async {
    String? savedLanguage = await UserDataPrefs().getLanguage();
    if (savedLanguage != "") {
      return Locale(savedLanguage!);
    } else {
      return WidgetsBinding.instance.window.locale;
    }
  }

  /// Cambia el idioma de la aplicación.
  void changeLanguage(Locale locale) async {
    if (_locale != locale) {
      userDataPrefs.setLanguage(locale.languageCode);
      setState(() {
        _locale = locale;
        deviceLanguage = _locale!.languageCode;
      });
    }
  }

  /// Limpia la caché de la aplicación al iniciar.
  Future<void> clearCache() async {
    try {
      final cacheDir = await getTemporaryDirectory();
      if (cacheDir.existsSync()) {
        cacheDir.deleteSync(recursive: true);
        debugPrint("Caché eliminada exitosamente al iniciar la app.");
      }
    } catch (e) {
      debugPrint("Error al limpiar la caché: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: Center(
            child: FullScreenLoader(),
          ),
        ),
      );
    }

    return MaterialApp(
      supportedLocales: L10n.all,
      navigatorKey: ref.watch(navigatorKeyProvider),
      locale: _locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      debugShowCheckedModeBanner: false,
      title: 'Appimotion+',
      theme: AppTheme(selectedColor: 0).getTheme(),
      routes: appRoutes,
      home: UpgradeAlert(
        dialogStyle: UpgradeDialogStyle.cupertino,
        barrierDismissible: true,
        showLater: false,
        showIgnore: false,
        upgrader: Upgrader(
          durationUntilAlertAgain: const Duration(seconds: 1),
          countryCode: _locale?.languageCode == "es" ? "es" : "us",
          messages: UpgraderMessages(
              code: Platform.isIOS
                  ? _locale?.languageCode
                  : _locale?.countryCode),
        ),
        child: const LoginView(),
      ),
    );
  }
}
