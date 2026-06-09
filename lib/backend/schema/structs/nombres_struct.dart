// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class NombresStruct extends FFFirebaseStruct {
  NombresStruct({
    String? nombre,
    String? apellido,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _nombre = nombre,
        _apellido = apellido,
        super(firestoreUtilData);

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  set nombre(String? val) => _nombre = val;

  bool hasNombre() => _nombre != null;

  // "apellido" field.
  String? _apellido;
  String get apellido => _apellido ?? '';
  set apellido(String? val) => _apellido = val;

  bool hasApellido() => _apellido != null;

  static NombresStruct fromMap(Map<String, dynamic> data) => NombresStruct(
        nombre: data['nombre'] as String?,
        apellido: data['apellido'] as String?,
      );

  static NombresStruct? maybeFromMap(dynamic data) =>
      data is Map ? NombresStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'nombre': _nombre,
        'apellido': _apellido,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'nombre': serializeParam(
          _nombre,
          ParamType.String,
        ),
        'apellido': serializeParam(
          _apellido,
          ParamType.String,
        ),
      }.withoutNulls;

  static NombresStruct fromSerializableMap(Map<String, dynamic> data) =>
      NombresStruct(
        nombre: deserializeParam(
          data['nombre'],
          ParamType.String,
          false,
        ),
        apellido: deserializeParam(
          data['apellido'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'NombresStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is NombresStruct &&
        nombre == other.nombre &&
        apellido == other.apellido;
  }

  @override
  int get hashCode => const ListEquality().hash([nombre, apellido]);
}

NombresStruct createNombresStruct({
  String? nombre,
  String? apellido,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    NombresStruct(
      nombre: nombre,
      apellido: apellido,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

NombresStruct? updateNombresStruct(
  NombresStruct? nombres, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    nombres
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addNombresStructData(
  Map<String, dynamic> firestoreData,
  NombresStruct? nombres,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (nombres == null) {
    return;
  }
  if (nombres.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && nombres.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final nombresData = getNombresFirestoreData(nombres, forFieldValue);
  final nestedData = nombresData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = nombres.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getNombresFirestoreData(
  NombresStruct? nombres, [
  bool forFieldValue = false,
]) {
  if (nombres == null) {
    return {};
  }
  final firestoreData = mapToFirestore(nombres.toMap());

  // Add any Firestore field values
  mapToFirestore(nombres.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getNombresListFirestoreData(
  List<NombresStruct>? nombress,
) =>
    nombress?.map((e) => getNombresFirestoreData(e, true)).toList() ?? [];
