import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProductosRecord extends FirestoreRecord {
  ProductosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "fechaa" field.
  String? _fechaa;
  String get fechaa => _fechaa ?? '';
  bool hasFechaa() => _fechaa != null;

  // "historial" field.
  double? _historial;
  double get historial => _historial ?? 0.0;
  bool hasHistorial() => _historial != null;

  // "descripcion" field.
  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

  // "categoria" field.
  String? _categoria;
  String get categoria => _categoria ?? '';
  bool hasCategoria() => _categoria != null;

  // "envase" field.
  String? _envase;
  String get envase => _envase ?? '';
  bool hasEnvase() => _envase != null;

  // "cantidad" field.
  int? _cantidad;
  int get cantidad => _cantidad ?? 0;
  bool hasCantidad() => _cantidad != null;

  // "precio" field.
  int? _precio;
  int get precio => _precio ?? 0;
  bool hasPrecio() => _precio != null;

  // "preciocliente" field.
  int? _preciocliente;
  int get preciocliente => _preciocliente ?? 0;
  bool hasPreciocliente() => _preciocliente != null;

  // "ref_user" field.
  DocumentReference? _refUser;
  DocumentReference? get refUser => _refUser;
  bool hasRefUser() => _refUser != null;

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
    _fechaa = snapshotData['fechaa'] as String?;
    _historial = castToType<double>(snapshotData['historial']);
    _descripcion = snapshotData['descripcion'] as String?;
    _categoria = snapshotData['categoria'] as String?;
    _envase = snapshotData['envase'] as String?;
    _cantidad = castToType<int>(snapshotData['cantidad']);
    _precio = castToType<int>(snapshotData['precio']);
    _preciocliente = castToType<int>(snapshotData['preciocliente']);
    _refUser = snapshotData['ref_user'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Productos');

  static Stream<ProductosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ProductosRecord.fromSnapshot(s));

  static Future<ProductosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ProductosRecord.fromSnapshot(s));

  static ProductosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ProductosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ProductosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ProductosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ProductosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ProductosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createProductosRecordData({
  String? nombre,
  String? fechaa,
  double? historial,
  String? descripcion,
  String? categoria,
  String? envase,
  int? cantidad,
  int? precio,
  int? preciocliente,
  DocumentReference? refUser,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'fechaa': fechaa,
      'historial': historial,
      'descripcion': descripcion,
      'categoria': categoria,
      'envase': envase,
      'cantidad': cantidad,
      'precio': precio,
      'preciocliente': preciocliente,
      'ref_user': refUser,
    }.withoutNulls,
  );

  return firestoreData;
}

class ProductosRecordDocumentEquality implements Equality<ProductosRecord> {
  const ProductosRecordDocumentEquality();

  @override
  bool equals(ProductosRecord? e1, ProductosRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.fechaa == e2?.fechaa &&
        e1?.historial == e2?.historial &&
        e1?.descripcion == e2?.descripcion &&
        e1?.categoria == e2?.categoria &&
        e1?.envase == e2?.envase &&
        e1?.cantidad == e2?.cantidad &&
        e1?.precio == e2?.precio &&
        e1?.preciocliente == e2?.preciocliente &&
        e1?.refUser == e2?.refUser;
  }

  @override
  int hash(ProductosRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.fechaa,
        e?.historial,
        e?.descripcion,
        e?.categoria,
        e?.envase,
        e?.cantidad,
        e?.precio,
        e?.preciocliente,
        e?.refUser
      ]);

  @override
  bool isValidKey(Object? o) => o is ProductosRecord;
}
