import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EnvaseRecord extends FirestoreRecord {
  EnvaseRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombrecliente" field.
  String? _nombrecliente;
  String get nombrecliente => _nombrecliente ?? '';
  bool hasNombrecliente() => _nombrecliente != null;

  // "nombreproducto" field.
  String? _nombreproducto;
  String get nombreproducto => _nombreproducto ?? '';
  bool hasNombreproducto() => _nombreproducto != null;

  // "cantidad" field.
  double? _cantidad;
  double get cantidad => _cantidad ?? 0.0;
  bool hasCantidad() => _cantidad != null;

  // "fecha" field.
  String? _fecha;
  String get fecha => _fecha ?? '';
  bool hasFecha() => _fecha != null;

  // "telefono" field.
  double? _telefono;
  double get telefono => _telefono ?? 0.0;
  bool hasTelefono() => _telefono != null;

  void _initializeFields() {
    _nombrecliente = snapshotData['nombrecliente'] as String?;
    _nombreproducto = snapshotData['nombreproducto'] as String?;
    _cantidad = castToType<double>(snapshotData['cantidad']);
    _fecha = snapshotData['fecha'] as String?;
    _telefono = castToType<double>(snapshotData['telefono']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('envase');

  static Stream<EnvaseRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EnvaseRecord.fromSnapshot(s));

  static Future<EnvaseRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EnvaseRecord.fromSnapshot(s));

  static EnvaseRecord fromSnapshot(DocumentSnapshot snapshot) => EnvaseRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EnvaseRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EnvaseRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EnvaseRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EnvaseRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEnvaseRecordData({
  String? nombrecliente,
  String? nombreproducto,
  double? cantidad,
  String? fecha,
  double? telefono,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombrecliente': nombrecliente,
      'nombreproducto': nombreproducto,
      'cantidad': cantidad,
      'fecha': fecha,
      'telefono': telefono,
    }.withoutNulls,
  );

  return firestoreData;
}

class EnvaseRecordDocumentEquality implements Equality<EnvaseRecord> {
  const EnvaseRecordDocumentEquality();

  @override
  bool equals(EnvaseRecord? e1, EnvaseRecord? e2) {
    return e1?.nombrecliente == e2?.nombrecliente &&
        e1?.nombreproducto == e2?.nombreproducto &&
        e1?.cantidad == e2?.cantidad &&
        e1?.fecha == e2?.fecha &&
        e1?.telefono == e2?.telefono;
  }

  @override
  int hash(EnvaseRecord? e) => const ListEquality().hash([
        e?.nombrecliente,
        e?.nombreproducto,
        e?.cantidad,
        e?.fecha,
        e?.telefono
      ]);

  @override
  bool isValidKey(Object? o) => o is EnvaseRecord;
}
