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

import 'dart:convert';
import 'package:http/http.dart' as http;

Future enviarNotificacionPedido(
  String playerID,
  String contenido,
  String codigoPedido,
) async {
  // ID de tu aplicación OneSignal
  String appId = "0eb339c8-44a0-45e7-b8eb-c36423776ea5";

  // Tu REST API KEY proporcionada
  String restApiKey =
      "os_v2_app_b2zttsceubc6pohlynscg53ouv33z2mymxce4df2djxwmxictiyflgtljjsczsnx6ikfok6banhpde2nficvymtl2hoyfybxgm4m3ja";

  var header = {
    "Content-Type": "application/json; charset=utf-8",
    "Authorization": "Basic $restApiKey"
  };

  var request = {
    "app_id": appId,
    "include_player_ids": [playerID],

    // Configuración para que la notificación sea flotante (Prioridad Máxima)
    "priority": 10,
    "android_visibility": 1,

    // Sonido personalizado: Usando tu asset sonidoAPP
    "android_sound": "sonidoAPP",

    // Logo a color de Depósito Alex
    "large_icon":
        "https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/desposito-alex-o-y-hf119a/assets/tuxye4mvzqbq/DEPOSITO_ALEX.png",

    "headings": {"en": "Depósito Alex"},
    "contents": {
      "en": "$contenido. Pedido: #$codigoPedido. Revisa los detalles en la app."
    },
  };

  try {
    var response = await http.post(
      Uri.parse('https://onesignal.com/api/v1/notifications'),
      headers: header,
      body: json.encode(request),
    );

    if (response.statusCode == 200) {
      print("Notificación enviada con éxito.");
    } else {
      print("Error de OneSignal: ${response.body}");
    }
  } catch (e) {
    print("Error de red: $e");
  }
}
