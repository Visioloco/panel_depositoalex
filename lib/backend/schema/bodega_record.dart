import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BodegaRecord extends FirestoreRecord {
  BodegaRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "refpedido" field.
  DocumentReference? _refpedido;
  DocumentReference? get refpedido => _refpedido;
  bool hasRefpedido() => _refpedido != null;

  // "refcliente" field.
  DocumentReference? _refcliente;
  DocumentReference? get refcliente => _refcliente;
  bool hasRefcliente() => _refcliente != null;

  // "NOMBRECLIENTE" field.
  String? _nombrecliente;
  String get nombrecliente => _nombrecliente ?? '';
  bool hasNombrecliente() => _nombrecliente != null;

  // "cantidad" field.
  int? _cantidad;
  int get cantidad => _cantidad ?? 0;
  bool hasCantidad() => _cantidad != null;

  // "precio" field.
  int? _precio;
  int get precio => _precio ?? 0;
  bool hasPrecio() => _precio != null;

  // "categoria" field.
  String? _categoria;
  String get categoria => _categoria ?? '';
  bool hasCategoria() => _categoria != null;

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
    _refpedido = snapshotData['refpedido'] as DocumentReference?;
    _refcliente = snapshotData['refcliente'] as DocumentReference?;
    _nombrecliente = snapshotData['NOMBRECLIENTE'] as String?;
    _cantidad = castToType<int>(snapshotData['cantidad']);
    _precio = castToType<int>(snapshotData['precio']);
    _categoria = snapshotData['categoria'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('bodega');

  static Stream<BodegaRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => BodegaRecord.fromSnapshot(s));

  static Future<BodegaRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => BodegaRecord.fromSnapshot(s));

  static BodegaRecord fromSnapshot(DocumentSnapshot snapshot) => BodegaRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static BodegaRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      BodegaRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'BodegaRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is BodegaRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createBodegaRecordData({
  String? nombre,
  DocumentReference? refpedido,
  DocumentReference? refcliente,
  String? nombrecliente,
  int? cantidad,
  int? precio,
  String? categoria,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'refpedido': refpedido,
      'refcliente': refcliente,
      'NOMBRECLIENTE': nombrecliente,
      'cantidad': cantidad,
      'precio': precio,
      'categoria': categoria,
    }.withoutNulls,
  );

  return firestoreData;
}

class BodegaRecordDocumentEquality implements Equality<BodegaRecord> {
  const BodegaRecordDocumentEquality();

  @override
  bool equals(BodegaRecord? e1, BodegaRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.refpedido == e2?.refpedido &&
        e1?.refcliente == e2?.refcliente &&
        e1?.nombrecliente == e2?.nombrecliente &&
        e1?.cantidad == e2?.cantidad &&
        e1?.precio == e2?.precio &&
        e1?.categoria == e2?.categoria;
  }

  @override
  int hash(BodegaRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.refpedido,
        e?.refcliente,
        e?.nombrecliente,
        e?.cantidad,
        e?.precio,
        e?.categoria
      ]);

  @override
  bool isValidKey(Object? o) => o is BodegaRecord;
}
