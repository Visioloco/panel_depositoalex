// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<String> generarFacturaDesdeReferencias(
  List<DocumentReference> sdd,
  String nombre,
  String numero,
  String numeroFactura, // <-- AHORA RECIBE EL CÓDIGO MANUALMENTE
) async {
  final formatter = NumberFormat.currency(
    locale: 'es_CO',
    symbol: r'$',
    decimalDigits: 2,
  );

  final buffer = StringBuffer();

  // Encabezado
  buffer.writeln("*Hola $nombre*\n");
  buffer.writeln("==========================================");
  buffer.writeln("                *FACTURA* ");
  buffer.writeln("          Depósito Alex                   ");
  buffer.writeln("         Contacto: 3206209573              ");
  buffer.writeln("==========================================");

  // USAMOS EL PARÁMETRO QUE PASASTE EN LUGAR DEL RANDOM
  buffer.writeln("Factura Nº: $numeroFactura");

  buffer.writeln("Fecha: ${DateFormat('dd/MM/yyyy').format(DateTime.now())}");
  buffer.writeln("==========================================\n");

  buffer.writeln("Descripción de productos:\n");

  buffer.writeln('${'*Nombre*'.padRight(15)}'
      '${'*Cant.*'.padLeft(7)}'
      '${'*Unitario*'.padLeft(15)}'
      '${'*Total*'.padLeft(15)}');
  buffer.writeln('-' * 55);

  num total = 0;

  for (final ref in sdd) {
    final docSnap = await ref.get();
    if (!docSnap.exists) continue;

    final data = docSnap.data() as Map<String, dynamic>;

    final nombreProd = (data['nombre'] ?? '').toString();
    final cantidad = (data['cantidad'] ?? 0) as num;
    final precioTotal = (data['precio'] ?? 0) as num;
    final precioUnitario = cantidad > 0 ? precioTotal / cantidad : 0;

    final nombreCorto = nombreProd.length > 15 ? nombreProd.substring(0, 12) + '...' : nombreProd.padRight(15);
    final strCantidad = cantidad.toString().padLeft(7);
    final strUnitario = formatter.format(precioUnitario).padLeft(15);
    final strTotal = formatter.format(precioTotal).padLeft(15);

    buffer.writeln('$nombreCorto$strCantidad$strUnitario$strTotal');

    total += precioTotal;
  }

  buffer.writeln('-' * 55);
  buffer.writeln('*TOTAL:*'.padRight(37) + formatter.format(total));
  buffer.writeln('\n*¡Gracias por tu compra!*\n');

  final facturaTexto = buffer.toString();
  final facturaEncoded = Uri.encodeComponent(facturaTexto);

  String numeroLimpio = numero.replaceAll(RegExp(r'[^0-9]'), '');
  if (numeroLimpio.length == 10) {
    numeroLimpio = '57$numeroLimpio';
  } else if (!numeroLimpio.startsWith('57')) {
    numeroLimpio = '57$numeroLimpio';
  }

  return "https://wa.me/$numeroLimpio?text=$facturaEncoded";
}
