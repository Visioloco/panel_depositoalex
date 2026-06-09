import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PedidoRecord extends FirestoreRecord {
  PedidoRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "crerador" field.
  DocumentReference? _crerador;
  DocumentReference? get crerador => _crerador;
  bool hasCrerador() => _crerador != null;

  // "productoselec" field.
  List<DocumentReference>? _productoselec;
  List<DocumentReference> get productoselec => _productoselec ?? const [];
  bool hasProductoselec() => _productoselec != null;

  // "fechaa" field.
  String? _fechaa;
  String get fechaa => _fechaa ?? '';
  bool hasFechaa() => _fechaa != null;

  // "Abono" field.
  int? _abono;
  int get abono => _abono ?? 0;
  bool hasAbono() => _abono != null;

  // "Deuda" field.
  int? _deuda;
  int get deuda => _deuda ?? 0;
  bool hasDeuda() => _deuda != null;

  // "monto" field.
  int? _monto;
  int get monto => _monto ?? 0;
  bool hasMonto() => _monto != null;

  // "categoria" field.
  String? _categoria;
  String get categoria => _categoria ?? '';
  bool hasCategoria() => _categoria != null;

  // "estado" field.
  bool? _estado;
  bool get estado => _estado ?? false;
  bool hasEstado() => _estado != null;

  // "codigo" field.
  int? _codigo;
  int get codigo => _codigo ?? 0;
  bool hasCodigo() => _codigo != null;

  // "estadobodega" field.
  String? _estadobodega;
  String get estadobodega => _estadobodega ?? '';
  bool hasEstadobodega() => _estadobodega != null;

  void _initializeFields() {
    _crerador = snapshotData['crerador'] as DocumentReference?;
    _productoselec = getDataList(snapshotData['productoselec']);
    _fechaa = snapshotData['fechaa'] as String?;
    _abono = castToType<int>(snapshotData['Abono']);
    _deuda = castToType<int>(snapshotData['Deuda']);
    _monto = castToType<int>(snapshotData['monto']);
    _categoria = snapshotData['categoria'] as String?;
    _estado = snapshotData['estado'] as bool?;
    _codigo = castToType<int>(snapshotData['codigo']);
    _estadobodega = snapshotData['estadobodega'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Pedido');

  static Stream<PedidoRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PedidoRecord.fromSnapshot(s));

  static Future<PedidoRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PedidoRecord.fromSnapshot(s));

  static PedidoRecord fromSnapshot(DocumentSnapshot snapshot) => PedidoRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PedidoRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PedidoRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PedidoRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PedidoRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPedidoRecordData({
  DocumentReference? crerador,
  String? fechaa,
  int? abono,
  int? deuda,
  int? monto,
  String? categoria,
  bool? estado,
  int? codigo,
  String? estadobodega,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'crerador': crerador,
      'fechaa': fechaa,
      'Abono': abono,
      'Deuda': deuda,
      'monto': monto,
      'categoria': categoria,
      'estado': estado,
      'codigo': codigo,
      'estadobodega': estadobodega,
    }.withoutNulls,
  );

  return firestoreData;
}

class PedidoRecordDocumentEquality implements Equality<PedidoRecord> {
  const PedidoRecordDocumentEquality();

  @override
  bool equals(PedidoRecord? e1, PedidoRecord? e2) {
    const listEquality = ListEquality();
    return e1?.crerador == e2?.crerador &&
        listEquality.equals(e1?.productoselec, e2?.productoselec) &&
        e1?.fechaa == e2?.fechaa &&
        e1?.abono == e2?.abono &&
        e1?.deuda == e2?.deuda &&
        e1?.monto == e2?.monto &&
        e1?.categoria == e2?.categoria &&
        e1?.estado == e2?.estado &&
        e1?.codigo == e2?.codigo &&
        e1?.estadobodega == e2?.estadobodega;
  }

  @override
  int hash(PedidoRecord? e) => const ListEquality().hash([
        e?.crerador,
        e?.productoselec,
        e?.fechaa,
        e?.abono,
        e?.deuda,
        e?.monto,
        e?.categoria,
        e?.estado,
        e?.codigo,
        e?.estadobodega
      ]);

  @override
  bool isValidKey(Object? o) => o is PedidoRecord;
}
