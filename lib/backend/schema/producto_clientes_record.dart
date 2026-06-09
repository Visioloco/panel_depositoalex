import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProductoClientesRecord extends FirestoreRecord {
  ProductoClientesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "ref" field.
  DocumentReference? _ref;
  DocumentReference? get ref => _ref;
  bool hasRef() => _ref != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "ideproduct" field.
  DocumentReference? _ideproduct;
  DocumentReference? get ideproduct => _ideproduct;
  bool hasIdeproduct() => _ideproduct != null;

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

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
    _ref = snapshotData['ref'] as DocumentReference?;
    _fecha = snapshotData['fecha'] as DateTime?;
    _ideproduct = snapshotData['ideproduct'] as DocumentReference?;
    _envase = snapshotData['envase'] as String?;
    _cantidad = castToType<int>(snapshotData['cantidad']);
    _precio = castToType<int>(snapshotData['precio']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('productoClientes');

  static Stream<ProductoClientesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ProductoClientesRecord.fromSnapshot(s));

  static Future<ProductoClientesRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => ProductoClientesRecord.fromSnapshot(s));

  static ProductoClientesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ProductoClientesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ProductoClientesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ProductoClientesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ProductoClientesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ProductoClientesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createProductoClientesRecordData({
  String? nombre,
  DocumentReference? ref,
  DateTime? fecha,
  DocumentReference? ideproduct,
  String? envase,
  int? cantidad,
  int? precio,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'ref': ref,
      'fecha': fecha,
      'ideproduct': ideproduct,
      'envase': envase,
      'cantidad': cantidad,
      'precio': precio,
    }.withoutNulls,
  );

  return firestoreData;
}

class ProductoClientesRecordDocumentEquality
    implements Equality<ProductoClientesRecord> {
  const ProductoClientesRecordDocumentEquality();

  @override
  bool equals(ProductoClientesRecord? e1, ProductoClientesRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.ref == e2?.ref &&
        e1?.fecha == e2?.fecha &&
        e1?.ideproduct == e2?.ideproduct &&
        e1?.envase == e2?.envase &&
        e1?.cantidad == e2?.cantidad &&
        e1?.precio == e2?.precio;
  }

  @override
  int hash(ProductoClientesRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.ref,
        e?.fecha,
        e?.ideproduct,
        e?.envase,
        e?.cantidad,
        e?.precio
      ]);

  @override
  bool isValidKey(Object? o) => o is ProductoClientesRecord;
}
