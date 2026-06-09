import 'package:cloud_firestore/cloud_firestore.dart';

Future<String> upsertBodegaCopy(
  DocumentReference? documentoExistente,
  String nombre,
  String refpedido,
  String refcliente,
  String nombrecliente,
  int cantidadNueva,
  int precioNuevo,
) async {
  try {
    final bodegaRef = FirebaseFirestore.instance.collection('bodega');
    final clienteRef = FirebaseFirestore.instance.collection('clientes').doc(refcliente);

    // 🔎 Buscar SOLO por nombre + cliente + categoría (sin refpedido)
    final query = await bodegaRef
        .where('nombre', isEqualTo: nombre)
        .where('refcliente', isEqualTo: clienteRef)
        .where('categoria', isEqualTo: 'ALCOHOL')
        .limit(1)
        .get();

    if (query.docs.isNotEmpty) {
      // ✅ Existe → sumar cantidad y precio
      final doc = query.docs.first;
      final data = doc.data();

      final cantidadActual = (data['cantidad'] ?? 0) as int;
      final precioActual = (data['precio'] ?? 0) as int;

      await doc.reference.update({
        'cantidad': cantidadActual + cantidadNueva,
        'precio': precioActual + precioNuevo,
      });

      print('📦 Producto actualizado en bodega.');
      return "actualizado";
    } else {
      // ✅ No existe → crear nuevo
      await bodegaRef.add({
        'nombre': nombre,
        'refcliente': clienteRef,
        'NOMBRECLIENTE': nombrecliente,
        'cantidad': cantidadNueva,
        'precio': precioNuevo,
        'categoria': 'ALCOHOL',
      });

      print('📦 Producto creado en bodega.');
      return "creado";
    }
  } catch (e) {
    print('❌ Error al actualizar bodega: $e');
    return "error: $e";
  }
}
