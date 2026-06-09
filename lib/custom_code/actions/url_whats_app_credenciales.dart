// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '/custom_code/actions/index.dart';
import '/flutter_flow/custom_functions.dart';

// ✅ Retorna null si el número es inválido, para que el widget lo maneje sin crash
Future<String?> urlWhatsAppCredenciales(String? numero) async {
  if (numero == null || numero.trim().isEmpty) {
    debugPrint('urlWhatsAppCredenciales: número vacío');
    return null;
  }

  // 1. Limpiar — solo dígitos
  String numeroLimpio = numero.replaceAll(RegExp(r'[^0-9]'), '');

  if (numeroLimpio.isEmpty) return null;

  // 2. Normalizar a formato Colombia +57
  if (numeroLimpio.length == 10) {
    // Celular colombiano sin indicativo
    numeroLimpio = '57$numeroLimpio';
  } else if (numeroLimpio.startsWith('57') && numeroLimpio.length == 12) {
    // Ya correcto
  } else if (!numeroLimpio.startsWith('57')) {
    // Otro formato — agregar 57
    numeroLimpio = '57$numeroLimpio';
  }

  // 3. Mensaje profesional
  final String mensaje = '🍻 *¡BIENVENIDO A DEPÓSITO ALEX!* 🥂\n\n'
      '¡Hola! Te hemos registrado correctamente en nuestra App de licores y bebidas. 📱✨\n\n'
      'Ya puedes empezar a realizar tus pedidos con las siguientes credenciales:\n\n'
      '📧 *Usuario:* `$numero@depositoalex.com`\n'
      '🔑 *Clave:* `$numero`\n\n'
      '🚀 *¡Aprovecha nuestras ofertas y abastece tu negocio hoy mismo!*\n\n'
      '🤝 *Depósito Alex: Calidad y rapidez en cada entrega.*';

  // 4. Codificar y retornar
  final String mensajeEncoded = Uri.encodeComponent(mensaje);
  return 'https://wa.me/$numeroLimpio?text=$mensajeEncoded';
}
