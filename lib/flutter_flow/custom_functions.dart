import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/auth/firebase_auth/auth_util.dart';

int listaTotal(List<int> subTotal) {
  int total = 0;
  for (int add in subTotal) {
    total += add;
  }
  return total;
}

DocumentReference returnDocReference(String id) {
  // return doc reference from id

  return FirebaseFirestore.instance.collection('Productos').doc(id);
}

int sumarPedido(List<ProductoClientesRecord> productosPedido) {
  int total = 0;
  for (var e in productosPedido) {
    total += e.precio;
  }

  return total;
}

String mayusculas(String letras) {
  // MAYUSCULA TODA LAS LETRAS
  return letras.toUpperCase();
}

String? fechaa(String fecha) {
  // creame una funcion que me guarde solamente la fecha del dispositivo
  String formattedDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
  return formattedDate;
}

String newCustomFunctionn(List<ProductosStruct> sdd) {
  final formatter = NumberFormat.currency(
    locale: 'es_CO',
    symbol: r'$',
    decimalDigits: 2,
  );

  final buffer = StringBuffer();

  // Fecha actual
  final fecha = DateFormat('dd/MM/yyyy').format(DateTime.now());

  // Número aleatorio de factura
  final numeroFactura = math.Random().nextInt(9000) + 1000;

  // Encabezado
  buffer.writeln('==========================================');
  buffer.writeln('                FACTURA                  ');
  buffer.writeln('         Depósito Alex                   ');
  buffer.writeln('        Contacto: 3206209573             ');
  buffer.writeln('==========================================');
  buffer.writeln('Factura Nº: $numeroFactura');
  buffer.writeln('Fecha: $fecha');
  buffer.writeln('==========================================\n');

  buffer.writeln('Descripción de productos:\n');

  // Encabezado de tabla con precio unitario y total
  buffer.writeln('${'Nombre'.padRight(15)}'
      '${'Cant.'.padLeft(7)}'
      '${'Unitario'.padLeft(15)}'
      '${'Total'.padLeft(15)}');
  buffer.writeln('-' * 55);

  num total = 0;

  for (var producto in sdd) {
    final nombre = producto.nombre.length > 15
        ? producto.nombre.substring(0, 12) + '...'
        : producto.nombre;

    final cantidad = producto.cantidad;
    final precioUnitario = producto.precio;
    final totalProducto = cantidad * precioUnitario;

    final strCantidad = cantidad.toString().padLeft(7);
    final strUnitario = formatter.format(precioUnitario).padLeft(15);
    final strTotal = formatter.format(totalProducto).padLeft(15);

    buffer.writeln('$nombre$strCantidad$strUnitario$strTotal');

    total += totalProducto;
  }

  buffer.writeln('-' * 55);
  buffer.writeln('TOTAL:'.padRight(37) + formatter.format(total));
  buffer.writeln('\n¡Gracias por tu compra!\n');

  return buffer.toString();
}

String? iniciales(
  String nombre,
  String apellido,
) {
  // devuelveme las iniciales del nombre y apellido en mayuscula
  return '${nombre[0].toUpperCase()}${apellido[0].toUpperCase()}';
}

String formatearFechaDesdeTexto(String fechaTexto) {
  try {
    final DateTime fecha = DateTime.parse(fechaTexto);
    return DateFormat("d 'de' MMMM 'del' y", 'es_ES').format(fecha);
  } catch (e) {
    return fechaTexto; // Si no puede convertir, retorna el texto original
  }
}

String unirnombre(
  String nombre,
  String apellido,
) {
  return '$nombre $apellido';
}

String? correo(String? numero) {
  // Verificamos si el número es nulo o está vacío
  if (numero == null || numero.isEmpty) {
    return null;
  }

  // Eliminamos espacios por seguridad y creamos el correo
  // Formato: numero@depositoalex.com
  String email = "${numero.trim()}@depositoalex.com";

  return email.toLowerCase();
}

int codigoramdon() {
  // Genera un número aleatorio entre 1000 y 9999
  return math.Random().nextInt(9000) + 1000;
}
