import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class Cart1Record extends FirestoreRecord {
  Cart1Record._(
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

  // "slelct" field.
  List<DocumentReference>? _slelct;
  List<DocumentReference> get slelct => _slelct ?? const [];
  bool hasSlelct() => _slelct != null;

  void _initializeFields() {
    _cantidadproduc = castToType<double>(snapshotData['cantidadproduc']);
    _selecproduc = getDataList(snapshotData['selecproduc']);
    _creador = snapshotData['creador'] as DocumentReference?;
    _codigo = castToType<double>(snapshotData['codigo']);
    _slelct = getDataList(snapshotData['slelct']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('cart1');

  static Stream<Cart1Record> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => Cart1Record.fromSnapshot(s));

  static Future<Cart1Record> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => Cart1Record.fromSnapshot(s));

  static Cart1Record fromSnapshot(DocumentSnapshot snapshot) => Cart1Record._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static Cart1Record getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      Cart1Record._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'Cart1Record(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is Cart1Record &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCart1RecordData({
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

class Cart1RecordDocumentEquality implements Equality<Cart1Record> {
  const Cart1RecordDocumentEquality();

  @override
  bool equals(Cart1Record? e1, Cart1Record? e2) {
    const listEquality = ListEquality();
    return e1?.cantidadproduc == e2?.cantidadproduc &&
        listEquality.equals(e1?.selecproduc, e2?.selecproduc) &&
        e1?.creador == e2?.creador &&
        e1?.codigo == e2?.codigo &&
        listEquality.equals(e1?.slelct, e2?.slelct);
  }

  @override
  int hash(Cart1Record? e) => const ListEquality().hash(
      [e?.cantidadproduc, e?.selecproduc, e?.creador, e?.codigo, e?.slelct]);

  @override
  bool isValidKey(Object? o) => o is Cart1Record;
}
