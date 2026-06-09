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

import 'package:intl/intl.dart'; // Para formateo de números y fecha

Future<String> generarLinkFactura(
  String nombreCliente,
  String numeroWhatsapp,
  List<DocumentReference> bodegaRefs,
) async {
  try {
    final formatter = NumberFormat("#,##0.00", "es_CO"); // Números: 10.000,00
    final fecha =
        DateFormat("EEEE d 'de' MMMM y", "es_ES").format(DateTime.now());

    // Encabezado con negrilla
    String mensaje = "Hola $nombreCliente\n\n";
    mensaje += "=========================================\n";
    mensaje += "            *TU BODEGA*\n";
    mensaje += "        *Depósito Alex*\n";
    mensaje += "*Fecha:* $fecha\n";
    mensaje += "*Contacto:* 3206209573\n";
    mensaje += "=========================================\n\n";
    mensaje += "Nombre                  Cant.   Unitario        Total\n";
    mensaje += "--------------------------------------------------------\n";

    double totalGeneral = 0;

    // Leer cada doc de la bodega
    for (final ref in bodegaRefs) {
      final snap = await ref.get();
      if (!snap.exists) continue;

      final data = snap.data() as Map<String, dynamic>;
      final nombre = data['nombre'] ?? '';
      final cantidad = (data['cantidad'] ?? 0) as num;
      final precioTotal = (data['precio'] ?? 0) as num;

      if (cantidad == 0) continue;

      final unitario = precioTotal / cantidad;
      final total = precioTotal;

      totalGeneral += total.toDouble();

      // Formateo de nombre (máx. 20 caracteres)
      final nombreFormateado =
          (nombre.length > 20) ? nombre.substring(0, 20) : nombre.padRight(20);

      // Nombre en negrilla
      mensaje +=
          "*$nombreFormateado*   ${cantidad.toString().padLeft(2)}   ${formatter.format(unitario)} \$   ${formatter.format(total)} \$\n";
    }

    mensaje += "--------------------------------------------------------\n";
    mensaje += "*TOTAL: ${formatter.format(totalGeneral)} \$*\n\n";
    mensaje += "*Gracias por tu Paciencia*";

    // Codificar mensaje para URL de WhatsApp
    final mensajeEncoded = Uri.encodeComponent(mensaje);

    // Asegurar formato +57
    String numeroFormateado = numeroWhatsapp.trim();
    if (!numeroFormateado.startsWith("57")) {
      numeroFormateado = "57$numeroFormateado";
    }

    // Link final con número dinámico en formato internacional
    final link = "https://wa.me/$numeroFormateado?text=$mensajeEncoded";

    return link;
  } catch (e) {
    return "Error generando link: $e";
  }
}
