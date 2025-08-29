/// Archivo `globals.dart`.
///
/// Este archivo contiene variables globales utilizadas en toda la aplicación,
/// como claves de servicios y configuraciones específicas del dispositivo.

import 'dart:io';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Clave de los servicios de Google.
///
/// Se selecciona la clave correspondiente según la plataforma (iOS o Android).
String googleServicesKey = Platform.isIOS
    ? dotenv.env['GOOGLE_API_KEY_IOS']!
    : dotenv.env['GOOGLE_API_KEY_ANDROID']!;

/// Idioma del dispositivo.
///
/// Esta variable se utiliza para almacenar el idioma actual del dispositivo.
String? deviceLanguage;
