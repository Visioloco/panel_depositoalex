// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart';
import '/flutter_flow/custom_functions.dart';
import 'package:flutter/material.dart';
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';

Future<List<ProductoClientesRecord>> convertirBodegaAProductoCliente(
  List<DocumentReference> bodegaRefs,
  DocumentReference clienteRef,
) async {
  /// MODIFY CODE ONLY BELOW THIS LINE
  if (bodegaRefs.isEmpty) return [];

  final snapshots = await Future.wait(bodegaRefs.map((ref) => ref.get()));

  final batch = FirebaseFirestore.instance.batch();
  final List<DocumentReference> nuevosDocsRefs = [];

  for (int i = 0; i < snapshots.length; i++) {
    final bodegaSnap = snapshots[i];

    if (!bodegaSnap.exists) continue;

    final data = bodegaSnap.data() as Map<String, dynamic>;
    final int cantidad = data['cantidad'] is int ? data['cantidad'] : int.tryParse(data['cantidad']?.toString() ?? '0') ?? 0;

    if (cantidad <= 0) continue;

    final String nombre = data['nombre'] ?? '';
    final double precio = data['precio'] is double ? data['precio'] : double.tryParse(data['precio']?.toString() ?? '0') ?? 0.0;

    final nuevoDocRef = FirebaseFirestore.instance.collection('productoClientes').doc();
    nuevosDocsRefs.add(nuevoDocRef);

    batch.set(nuevoDocRef, {
      'nombre': nombre,
      'cantidad': cantidad,
      'precio': precio,
      'ref': clienteRef,
      'fecha': FieldValue.serverTimestamp(),
      // ← batch.delete(refOriginal) ELIMINADO — la bodega se borra
      // filtrada por categoría en eliminarDocumentosBodega al crear pedido
    });
  }

  if (nuevosDocsRefs.isEmpty) return [];
  await batch.commit();

  final snapshotsNuevos = await Future.wait(nuevosDocsRefs.map((ref) => ref.get()));

  return snapshotsNuevos.map((snap) => ProductoClientesRecord.fromSnapshot(snap)).toList();

  /// MODIFY CODE ONLY ABOVE THIS LINE
}
