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

import 'package:onesignal_flutter/onesignal_flutter.dart';

Future oneSignal(DocumentReference? userRef) async {
  // 1. Inicialización con tu App ID real
  OneSignal.initialize("0eb339c8-44a0-45e7-b8eb-c36423776ea5");

  // 2. Solicitar permisos
  await OneSignal.Notifications.requestPermission(true);

  // 3. Obtener el ID del dispositivo
  String? deviceToken = OneSignal.User.pushSubscription.id;

  // 4. Lógica optimizada: Solo guarda si es necesario
  if (userRef != null && deviceToken != null && deviceToken.isNotEmpty) {
    final userSnapshot = await userRef.get();

    if (userSnapshot.exists) {
      // Obtenemos el ID guardado. Usamos try/catch por si el campo no existe aún.
      String? existingId;
      try {
        existingId = userSnapshot.get('onesignal_id');
      } catch (e) {
        existingId = null;
      }

      // Solo actualiza si el ID es nuevo o diferente
      if (existingId != deviceToken) {
        await userRef.update({
          'onesignal_id': deviceToken,
        });
      }
    }
  }
}
