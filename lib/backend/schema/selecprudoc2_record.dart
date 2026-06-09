import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class Selecprudoc2Record extends FirestoreRecord {
  Selecprudoc2Record._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "cantidad" field.
  double? _cantidad;
  double get cantidad => _cantidad ?? 0.0;
  bool hasCantidad() => _cantidad != null;

  // "precio" field.
  double? _precio;
  double get precio => _precio ?? 0.0;
  bool hasPrecio() => _precio != null;

  // "ref" field.
  DocumentReference? _ref;
  DocumentReference? get ref => _ref;
  bool hasRef() => _ref != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "deuda" field.
  double? _deuda;
  double get deuda => _deuda ?? 0.0;
  bool hasDeuda() => _deuda != null;

  // "lista" field.
  PedidosStruct? _lista;
  PedidosStruct get lista => _lista ?? PedidosStruct();
  bool hasLista() => _lista != null;

  // "ideproduct" field.
  DocumentReference? _ideproduct;
  DocumentReference? get ideproduct => _ideproduct;
  bool hasIdeproduct() => _ideproduct != null;

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
    _cantidad = castToType<double>(snapshotData['cantidad']);
    _precio = castToType<double>(snapshotData['precio']);
    _ref = snapshotData['ref'] as DocumentReference?;
    _fecha = snapshotData['fecha'] as DateTime?;
    _deuda = castToType<double>(snapshotData['deuda']);
    _lista = snapshotData['lista'] is PedidosStruct
        ? snapshotData['lista']
        : PedidosStruct.maybeFromMap(snapshotData['lista']);
    _ideproduct = snapshotData['ideproduct'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('selecprudoc2');

  static Stream<Selecprudoc2Record> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => Selecprudoc2Record.fromSnapshot(s));

  static Future<Selecprudoc2Record> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => Selecprudoc2Record.fromSnapshot(s));

  static Selecprudoc2Record fromSnapshot(DocumentSnapshot snapshot) =>
      Selecprudoc2Record._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static Selecprudoc2Record getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      Selecprudoc2Record._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'Selecprudoc2Record(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is Selecprudoc2Record &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSelecprudoc2RecordData({
  String? nombre,
  double? cantidad,
  double? precio,
  DocumentReference? ref,
  DateTime? fecha,
  double? deuda,
  PedidosStruct? lista,
  DocumentReference? ideproduct,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'cantidad': cantidad,
      'precio': precio,
      'ref': ref,
      'fecha': fecha,
      'deuda': deuda,
      'lista': PedidosStruct().toMap(),
      'ideproduct': ideproduct,
    }.withoutNulls,
  );

  // Handle nested data for "lista" field.
  addPedidosStructData(firestoreData, lista, 'lista');

  return firestoreData;
}

class Selecprudoc2RecordDocumentEquality
    implements Equality<Selecprudoc2Record> {
  const Selecprudoc2RecordDocumentEquality();

  @override
  bool equals(Selecprudoc2Record? e1, Selecprudoc2Record? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.cantidad == e2?.cantidad &&
        e1?.precio == e2?.precio &&
        e1?.ref == e2?.ref &&
        e1?.fecha == e2?.fecha &&
        e1?.deuda == e2?.deuda &&
        e1?.lista == e2?.lista &&
        e1?.ideproduct == e2?.ideproduct;
  }

  @override
  int hash(Selecprudoc2Record? e) => const ListEquality().hash([
        e?.nombre,
        e?.cantidad,
        e?.precio,
        e?.ref,
        e?.fecha,
        e?.deuda,
        e?.lista,
        e?.ideproduct
      ]);

  @override
  bool isValidKey(Object? o) => o is Selecprudoc2Record;
}
