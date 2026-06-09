import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AbonosRecord extends FirestoreRecord {
  AbonosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "fecha" field.
  String? _fecha;
  String get fecha => _fecha ?? '';
  bool hasFecha() => _fecha != null;

  // "ref" field.
  DocumentReference? _ref;
  DocumentReference? get ref => _ref;
  bool hasRef() => _ref != null;

  // "whasapp" field.
  int? _whasapp;
  int get whasapp => _whasapp ?? 0;
  bool hasWhasapp() => _whasapp != null;

  // "Cantidad" field.
  int? _cantidad;
  int get cantidad => _cantidad ?? 0;
  bool hasCantidad() => _cantidad != null;

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
    _fecha = snapshotData['fecha'] as String?;
    _ref = snapshotData['ref'] as DocumentReference?;
    _whasapp = castToType<int>(snapshotData['whasapp']);
    _cantidad = castToType<int>(snapshotData['Cantidad']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Abonos');

  static Stream<AbonosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AbonosRecord.fromSnapshot(s));

  static Future<AbonosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AbonosRecord.fromSnapshot(s));

  static AbonosRecord fromSnapshot(DocumentSnapshot snapshot) => AbonosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AbonosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AbonosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AbonosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AbonosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createAbonosRecordData({
  String? nombre,
  String? fecha,
  DocumentReference? ref,
  int? whasapp,
  int? cantidad,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'fecha': fecha,
      'ref': ref,
      'whasapp': whasapp,
      'Cantidad': cantidad,
    }.withoutNulls,
  );

  return firestoreData;
}

class AbonosRecordDocumentEquality implements Equality<AbonosRecord> {
  const AbonosRecordDocumentEquality();

  @override
  bool equals(AbonosRecord? e1, AbonosRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.fecha == e2?.fecha &&
        e1?.ref == e2?.ref &&
        e1?.whasapp == e2?.whasapp &&
        e1?.cantidad == e2?.cantidad;
  }

  @override
  int hash(AbonosRecord? e) => const ListEquality()
      .hash([e?.nombre, e?.fecha, e?.ref, e?.whasapp, e?.cantidad]);

  @override
  bool isValidKey(Object? o) => o is AbonosRecord;
}
