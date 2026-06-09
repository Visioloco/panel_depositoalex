import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CartRecord extends FirestoreRecord {
  CartRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "cantidadproduc" field.
  double? _cantidadproduc;
  double get cantidadproduc => _cantidadproduc ?? 0.0;
  bool hasCantidadproduc() => _cantidadproduc != null;

  // "selecproduc" field.
  List<DocumentReference>? _selecproduc;
  List<DocumentReference> get selecproduc => _selecproduc ?? const [];
  bool hasSelecproduc() => _selecproduc != null;

  // "creador" field.
  DocumentReference? _creador;
  DocumentReference? get creador => _creador;
  bool hasCreador() => _creador != null;

  // "codigo" field.
  double? _codigo;
  double get codigo => _codigo ?? 0.0;
  bool hasCodigo() => _codigo != null;

  void _initializeFields() {
    _cantidadproduc = castToType<double>(snapshotData['cantidadproduc']);
    _selecproduc = getDataList(snapshotData['selecproduc']);
    _creador = snapshotData['creador'] as DocumentReference?;
    _codigo = castToType<double>(snapshotData['codigo']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('cart');

  static Stream<CartRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CartRecord.fromSnapshot(s));

  static Future<CartRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CartRecord.fromSnapshot(s));

  static CartRecord fromSnapshot(DocumentSnapshot snapshot) => CartRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CartRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CartRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CartRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CartRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCartRecordData({
  double? cantidadproduc,
  DocumentReference? creador,
  double? codigo,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'cantidadproduc': cantidadproduc,
      'creador': creador,
      'codigo': codigo,
    }.withoutNulls,
  );

  return firestoreData;
}

class CartRecordDocumentEquality implements Equality<CartRecord> {
  const CartRecordDocumentEquality();

  @override
  bool equals(CartRecord? e1, CartRecord? e2) {
    const listEquality = ListEquality();
    return e1?.cantidadproduc == e2?.cantidadproduc &&
        listEquality.equals(e1?.selecproduc, e2?.selecproduc) &&
        e1?.creador == e2?.creador &&
        e1?.codigo == e2?.codigo;
  }

  @override
  int hash(CartRecord? e) => const ListEquality()
      .hash([e?.cantidadproduc, e?.selecproduc, e?.creador, e?.codigo]);

  @override
  bool isValidKey(Object? o) => o is CartRecord;
}
