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

Future enviarWhatsApp(
  String nombre,
  String numero,
  String cantidad,
) async {
  // Asegurar prefijo de Colombia
  String numeroFormateado = numero.trim();
  if (!numeroFormateado.startsWith('57')) {
    numeroFormateado = '57$numeroFormateado';
  }

  // Fecha actual con utilidad de FlutterFlow
  final fecha = dateTimeFormat('dd/MM/yyyy', DateTime.now());

  // Mensaje con título
  final mensaje = "📦 DEPÓSITO ALEX 📦\n"
      "-----------------------------\n"
      "Hola $nombre 👋,\n"
      "📅 Reporte del $fecha\n\n"
      "Actualmente tienes $cantidad envases en tu Negocio De nosotros 🏪.\n"
      "Por favor, revisa y confirma esta información ✅.\n\n"
      "¡Gracias por tu atención! 🙌";

  // Codificar mensaje
  final mensajeCodificado = Uri.encodeComponent(mensaje);

  // Crear URL de WhatsApp
  final url = "https://wa.me/$numeroFormateado?text=$mensajeCodificado";

  // Abrir con función nativa de FlutterFlow
  await launchURL(url);
}
