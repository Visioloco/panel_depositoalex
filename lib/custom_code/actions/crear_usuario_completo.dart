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

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<DocumentReference?> crearUsuarioCompleto(
  String? numero,
  String? nombre,
  String? apellido,
) async {
  if (numero == null || numero.trim().isEmpty) {
    debugPrint('crearUsuarioCompleto: número vacío');
    return null;
  }
  if (nombre == null || nombre.trim().isEmpty) {
    debugPrint('crearUsuarioCompleto: nombre vacío');
    return null;
  }

  final String numeroLimpio = numero.trim();
  final String email = '${numeroLimpio}@depositoalex.com'.toLowerCase();
  final String password = numeroLimpio;
  final String appName = 'SecondaryApp_${DateTime.now().microsecondsSinceEpoch}';

  // ✅ Si no hay apellido → "cliente" por defecto
  final String apellidoLimpio = (apellido == null || apellido.trim().isEmpty) ? 'cliente' : apellido.trim();

  // nombres solo usa apellido real, si es "cliente" queda solo el nombre
  final String nombreCompleto = apellidoLimpio == 'cliente' ? nombre.trim() : '${nombre.trim()} $apellidoLimpio'.trim();

  FirebaseApp? tempApp;

  try {
    tempApp = await Firebase.initializeApp(
      name: appName,
      options: Firebase.app().options,
    );

    final UserCredential userCredential =
        await FirebaseAuth.instanceFor(app: tempApp).createUserWithEmailAndPassword(email: email, password: password);

    final String? uid = userCredential.user?.uid;

    if (uid == null || uid.isEmpty) {
      debugPrint('crearUsuarioCompleto: uid nulo tras crear usuario');
      await tempApp.delete();
      return null;
    }

    final DocumentReference userRef = FirebaseFirestore.instance.collection('clientes').doc(uid);

    final int numeroInt = int.tryParse(numeroLimpio) ?? 0;

    await userRef.set({
      'nombre': nombre.trim(),
      'apellido': apellidoLimpio,
      'nombres': nombreCompleto,
      'FECHA': FieldValue.serverTimestamp(),
      'fecha': FieldValue.serverTimestamp(),
      'correo': email,
      'clave': password,
      'whatsaap': numeroInt,
      'admin': false,
      'rol': 'cliente',
      'uid': uid,
    });

    await tempApp.delete();
    tempApp = null;

    debugPrint('crearUsuarioCompleto: cliente creado OK — uid: $uid');
    return userRef;
  } on FirebaseAuthException catch (e) {
    debugPrint('crearUsuarioCompleto FirebaseAuthException: ${e.code} — ${e.message}');

    if (e.code == 'email-already-in-use') {
      debugPrint('crearUsuarioCompleto: email ya existe, buscando doc existente…');
      try {
        final existing = await FirebaseFirestore.instance.collection('clientes').where('correo', isEqualTo: email).limit(1).get();

        if (existing.docs.isNotEmpty) {
          debugPrint('crearUsuarioCompleto: doc existente encontrado');
          await tempApp?.delete();
          return existing.docs.first.reference;
        }
      } catch (_) {}
    }

    await tempApp?.delete();
    return null;
  } catch (e) {
    debugPrint('crearUsuarioCompleto error genérico: $e');
    await tempApp?.delete();
    return null;
  }
}
