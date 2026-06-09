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

Future<String> crearOActualizarEnvasesDesdePedido(
  DocumentReference pedidoRef,
  int numero, // Teléfono recibido como número
) async {
  /// MODIFY CODE ONLY BELOW THIS LINE

  // 1. Obtener el pedido de forma rápida
  final pedidoSnap = await pedidoRef.get();
  if (!pedidoSnap.exists) return 'Pedido no encontrado';

  final pedidoData = pedidoSnap.data() as Map<String, dynamic>;
  final List<dynamic> productosRefs = pedidoData['productoselec'] ?? [];

  if (productosRefs.isEmpty) return 'No hay productos en el pedido';

  String nombreCliente = '';

  // 2. Obtener nombre del cliente y procesar productos en paralelo
  // Usamos Future.wait para que todas las consultas ocurran al mismo tiempo
  final List<Future<dynamic>> tareas = [];

  // Tarea para el cliente
  final creadorRef = pedidoData['crerador'] as DocumentReference?;
  Future<void> obtenerCliente = Future.value();
  if (creadorRef != null) {
    obtenerCliente = creadorRef.get().then((snap) {
      if (snap.exists) {
        nombreCliente = (snap.data() as Map<String, dynamic>)['nombre'] ?? '';
      }
    });
  }

  // Tareas para los productos
  final Future<List<DocumentSnapshot>> consultasProductos =
      Future.wait(productosRefs.map((ref) => (ref as DocumentReference).get()));

  // Esperamos a que todo termine (cliente y productos)
  await Future.wait([obtenerCliente, consultasProductos]);
  final snapshotsProductos = await consultasProductos;

  // 3. Calcular total de envases localmente (ya con los datos en mano)
  int totalEnvases = 0;
  for (final snap in snapshotsProductos) {
    if (snap.exists) {
      final data = snap.data() as Map<String, dynamic>;
      final tieneEnvase = data['envase']?.toString().toLowerCase() == 'si';
      if (tieneEnvase) {
        totalEnvases += (data['cantidad'] ?? 0) as int;
      }
    }
  }

  // 4. Actualización final en Firebase
  if (totalEnvases > 0 && nombreCliente.isNotEmpty) {
    final fecha = DateFormat('yyyy-MM-dd').format(DateTime.now());

    final query = await FirebaseFirestore.instance
        .collection('envase')
        .where('nombrecliente', isEqualTo: nombreCliente)
        .limit(1)
        .get();

    if (query.docs.isNotEmpty) {
      final doc = query.docs.first;
      final cantidadActual = doc.data()['cantidad'] ?? 0;
      await doc.reference.update({
        'cantidad': cantidadActual + totalEnvases,
        'telefono': numero,
        'fecha': fecha,
      });
    } else {
      await FirebaseFirestore.instance.collection('envase').add({
        'nombrecliente': nombreCliente,
        'cantidad': totalEnvases,
        'telefono': numero,
        'fecha': fecha,
      });
    }
    return 'Proceso completado: $totalEnvases envases registrados';
  }

  return 'No se registraron envases (Total: $totalEnvases, Cliente: $nombreCliente)';

  /// MODIFY CODE ONLY ABOVE THIS LINE
}
