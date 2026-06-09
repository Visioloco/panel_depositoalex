// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart';
import '/flutter_flow/custom_functions.dart';
import 'package:flutter/material.dart';
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'dart:math';

/// Consolida uno o varios pedidos ALCOHOL de un cliente.
///
/// • Si solo hay **1 pedido** → retorna su referencia directamente (sin crear nada).
/// • Si hay **2 o más pedidos** → fusiona productos duplicados, crea un nuevo
///   pedido consolidado, elimina los originales y retorna la nueva referencia.
/// • Si la lista está vacía o todos los pedidos están vacíos → retorna `null`.
Future<DocumentReference?> consolidarPedidosYCrearNuevoALCOHOL(
  List<DocumentReference> pedidos,
  DocumentReference clienteRef,
) async {
  /// MODIFY CODE ONLY BELOW THIS LINE

  if (pedidos.isEmpty) return null;

  // ── Caso rápido: un solo pedido, navegar directo ──────────────────────────
  if (pedidos.length == 1) return pedidos.first;

  final db = FirebaseFirestore.instance;

  try {
    // ── 1. Leer todos los pedidos en paralelo ─────────────────────────────
    final pedidosSnaps = await Future.wait(pedidos.map((r) => r.get()));

    final todasLasRefs = <DocumentReference>[];
    for (final snap in pedidosSnaps) {
      if (!snap.exists) continue;
      final data = snap.data() as Map<String, dynamic>;
      final refs = (data['productoselec'] as List<dynamic>? ?? []).whereType<DocumentReference>();
      todasLasRefs.addAll(refs);
    }

    // Si no hay productos en ningún pedido, eliminar y salir
    if (todasLasRefs.isEmpty) {
      final batch = db.batch();
      for (final r in pedidos) batch.delete(r);
      await batch.commit();
      return null;
    }

    // ── 2. Leer todos los productos en paralelo ───────────────────────────
    final productosSnaps = await Future.wait(todasLasRefs.map((r) => r.get()));

    // ── 3. Fusionar productos por nombre en memoria ───────────────────────
    final fusionados = <String, _ProductoFusionado>{};

    for (final snap in productosSnaps) {
      if (!snap.exists) continue;
      final data = snap.data() as Map<String, dynamic>;
      final nombre = (data['nombre'] as String?)?.trim();
      if (nombre == null || nombre.isEmpty) continue;

      final cantidad = ((data['cantidad'] ?? 0) as num).toDouble();
      final precio = ((data['precio'] ?? 0) as num).toDouble();
      final ref = data['ref'];

      if (fusionados.containsKey(nombre)) {
        fusionados[nombre]!.cantidad += cantidad;
        fusionados[nombre]!.precio += precio;
      } else {
        fusionados[nombre] = _ProductoFusionado(
          nombre: nombre,
          cantidad: cantidad,
          precio: precio,
          ref: ref,
        );
      }
    }

    if (fusionados.isEmpty) return null;

    // ── 4. Construir batch atómico ────────────────────────────────────────
    final batch = db.batch();
    final nuevasRefs = <DocumentReference>[];
    double montoTotal = 0;
    final now = DateTime.now();
    final fechaTexto = DateFormat('yyyy-MM-dd').format(now);
    final codigoRandom = Random().nextInt(9000) + 1000;

    // 4a. Crear documentos de productos consolidados
    for (final p in fusionados.values) {
      final ref = db.collection('productoClientes').doc();
      batch.set(ref, {
        'nombre': p.nombre,
        'cantidad': p.cantidad,
        'precio': p.precio,
        'ref': p.ref,
        'fecha': Timestamp.fromDate(now),
      });
      nuevasRefs.add(ref);
      montoTotal += p.precio;
    }

    // 4b. Crear nuevo pedido consolidado
    final nuevoPedidoRef = db.collection('Pedido').doc();
    batch.set(nuevoPedidoRef, {
      'crerador': clienteRef,
      'productoselec': nuevasRefs,
      'monto': montoTotal,
      'Deuda': montoTotal,
      'Abono': 0,
      'fechaa': fechaTexto,
      'categoria': 'ALCOHOL',
      'codigo': codigoRandom,
      'estado': true,
    });

    // 4c. Eliminar pedidos originales
    for (final r in pedidos) batch.delete(r);

    // ── 5. Ejecutar todo atómicamente ─────────────────────────────────────
    await batch.commit();

    return nuevoPedidoRef;
  } catch (e, st) {
    debugPrint('❌ consolidarPedidosALCOHOL: $e\n$st');
    return null;
  }

  /// MODIFY CODE ONLY ABOVE THIS LINE
}

// ── Modelo interno de fusión ──────────────────────────────────────────────────
class _ProductoFusionado {
  final String nombre;
  final dynamic ref;
  double cantidad;
  double precio;

  _ProductoFusionado({
    required this.nombre,
    required this.cantidad,
    required this.precio,
    required this.ref,
  });
}
