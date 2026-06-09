// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ProductosStruct extends FFFirebaseStruct {
  ProductosStruct({
    String? nombre,
    double? cantidad,
    double? precio,
    DocumentReference? ref,
    String? fecha,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _nombre = nombre,
        _cantidad = cantidad,
        _precio = precio,
        _ref = ref,
        _fecha = fecha,
        super(firestoreUtilData);

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  set nombre(String? val) => _nombre = val;

  bool hasNombre() => _nombre != null;

  // "cantidad" field.
  double? _cantidad;
  double get cantidad => _cantidad ?? 0.0;
  set cantidad(double? val) => _cantidad = val;

  void incrementCantidad(double amount) => cantidad = cantidad + amount;

  bool hasCantidad() => _cantidad != null;

  // "precio" field.
  double? _precio;
  double get precio => _precio ?? 0.0;
  set precio(double? val) => _precio = val;

  void incrementPrecio(double amount) => precio = precio + amount;

  bool hasPrecio() => _precio != null;

  // "ref" field.
  DocumentReference? _ref;
  DocumentReference? get ref => _ref;
  set ref(DocumentReference? val) => _ref = val;

  bool hasRef() => _ref != null;

  // "fecha" field.
  String? _fecha;
  String get fecha => _fecha ?? '';
  set fecha(String? val) => _fecha = val;

  bool hasFecha() => _fecha != null;

  static ProductosStruct fromMap(Map<String, dynamic> data) => ProductosStruct(
        nombre: data['nombre'] as String?,
        cantidad: castToType<double>(data['cantidad']),
        precio: castToType<double>(data['precio']),
        ref: data['ref'] as DocumentReference?,
        fecha: data['fecha'] as String?,
      );

  static ProductosStruct? maybeFromMap(dynamic data) => data is Map
      ? ProductosStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'nombre': _nombre,
        'cantidad': _cantidad,
        'precio': _precio,
        'ref': _ref,
        'fecha': _fecha,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'nombre': serializeParam(
          _nombre,
          ParamType.String,
        ),
        'cantidad': serializeParam(
          _cantidad,
          ParamType.double,
        ),
        'precio': serializeParam(
          _precio,
          ParamType.double,
        ),
        'ref': serializeParam(
          _ref,
          ParamType.DocumentReference,
        ),
        'fecha': serializeParam(
          _fecha,
          ParamType.String,
        ),
      }.withoutNulls;

  static ProductosStruct fromSerializableMap(Map<String, dynamic> data) =>
      ProductosStruct(
        nombre: deserializeParam(
          data['nombre'],
          ParamType.String,
          false,
        ),
        cantidad: deserializeParam(
          data['cantidad'],
          ParamType.double,
          false,
        ),
        precio: deserializeParam(
          data['precio'],
          ParamType.double,
          false,
        ),
        ref: deserializeParam(
          data['ref'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['clientes'],
        ),
        fecha: deserializeParam(
          data['fecha'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ProductosStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ProductosStruct &&
        nombre == other.nombre &&
        cantidad == other.cantidad &&
        precio == other.precio &&
        ref == other.ref &&
        fecha == other.fecha;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([nombre, cantidad, precio, ref, fecha]);
}

ProductosStruct createProductosStruct({
  String? nombre,
  double? cantidad,
  double? precio,
  DocumentReference? ref,
  String? fecha,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ProductosStruct(
      nombre: nombre,
      cantidad: cantidad,
      precio: precio,
      ref: ref,
      fecha: fecha,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ProductosStruct? updateProductosStruct(
  ProductosStruct? productos, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    productos
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addProductosStructData(
  Map<String, dynamic> firestoreData,
  ProductosStruct? productos,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (productos == null) {
    return;
  }
  if (productos.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && productos.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final productosData = getProductosFirestoreData(productos, forFieldValue);
  final nestedData = productosData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = productos.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getProductosFirestoreData(
  ProductosStruct? productos, [
  bool forFieldValue = false,
]) {
  if (productos == null) {
    return {};
  }
  final firestoreData = mapToFirestore(productos.toMap());

  // Add any Firestore field values
  mapToFirestore(productos.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getProductosListFirestoreData(
  List<ProductosStruct>? productoss,
) =>
    productoss?.map((e) => getProductosFirestoreData(e, true)).toList() ?? [];
