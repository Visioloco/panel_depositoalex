// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart';
import '/flutter_flow/custom_functions.dart';
import 'package:flutter/material.dart';
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart'; // ← ESTE ERA EL QUE FALTABA

Future<void> eliminarDocumentosBodega(
  List<DocumentReference> bodegaRefs,
  String categoria,
) async {
  if (bodegaRefs.isEmpty) return;

  final refsAEliminar = <DocumentReference>[];

  for (final ref in bodegaRefs) {
    try {
      final snap = await ref.get();
      if (snap.exists) {
        final data = snap.data() as Map<String, dynamic>?;
        if (data != null && data['categoria'] == categoria) {
          refsAEliminar.add(ref);
        }
      }
    } catch (_) {}
  }

  if (refsAEliminar.isEmpty) return;

  const int kBatchSize = 500;
  final db = FirebaseFirestore.instance;
  final futures = <Future<void>>[];
  final errors = <String>[];

  for (int i = 0; i < refsAEliminar.length; i += kBatchSize) {
    final chunk = refsAEliminar.sublist(
      i,
      (i + kBatchSize).clamp(0, refsAEliminar.length),
    );
    futures.add(
      _commitDeleteBatch(db, chunk).catchError((e) {
        errors.add('Lote [${i ~/ kBatchSize + 1}]: $e');
      }),
    );
  }

  await Future.wait(futures);

  if (errors.isNotEmpty) {
    throw Exception(
      'eliminarDocumentosBodega: ${errors.length} lote(s) fallaron.\n'
      '${errors.join('\n')}',
    );
  }
}

Future<void> _commitDeleteBatch(
  FirebaseFirestore db,
  List<DocumentReference> refs,
) async {
  final batch = db.batch();
  for (final ref in refs) {
    batch.delete(ref);
  }
  await batch.commit();
}
