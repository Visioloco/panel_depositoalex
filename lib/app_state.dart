import 'package:flutter/material.dart';
import 'flutter_flow/request_manager.dart';
import '/backend/backend.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  bool _BUSCANDO = false;
  bool get BUSCANDO => _BUSCANDO;
  set BUSCANDO(bool value) {
    _BUSCANDO = value;
  }

  bool _BUSQUEDA1 = false;
  bool get BUSQUEDA1 => _BUSQUEDA1;
  set BUSQUEDA1(bool value) {
    _BUSQUEDA1 = value;
  }

  double _cantidadselecionada = 0.0;
  double get cantidadselecionada => _cantidadselecionada;
  set cantidadselecionada(double value) {
    _cantidadselecionada = value;
  }

  double _cantidadselec2 = 0.0;
  double get cantidadselec2 => _cantidadselec2;
  set cantidadselec2(double value) {
    _cantidadselec2 = value;
  }

  DocumentReference? _ref =
      FirebaseFirestore.instance.doc('/Productos/YgFyK6lzSJ178fHZzzCN');
  DocumentReference? get ref => _ref;
  set ref(DocumentReference? value) {
    _ref = value;
  }

  List<PedidosStruct> _pedido = [];
  List<PedidosStruct> get pedido => _pedido;
  set pedido(List<PedidosStruct> value) {
    _pedido = value;
  }

  void addToPedido(PedidosStruct value) {
    pedido.add(value);
  }

  void removeFromPedido(PedidosStruct value) {
    pedido.remove(value);
  }

  void removeAtIndexFromPedido(int index) {
    pedido.removeAt(index);
  }

  void updatePedidoAtIndex(
    int index,
    PedidosStruct Function(PedidosStruct) updateFn,
  ) {
    pedido[index] = updateFn(_pedido[index]);
  }

  void insertAtIndexInPedido(int index, PedidosStruct value) {
    pedido.insert(index, value);
  }

  double _actualizar = 0.0;
  double get actualizar => _actualizar;
  set actualizar(double value) {
    _actualizar = value;
  }

  List<DocumentReference> _selesc = [];
  List<DocumentReference> get selesc => _selesc;
  set selesc(List<DocumentReference> value) {
    _selesc = value;
  }

  void addToSelesc(DocumentReference value) {
    selesc.add(value);
  }

  void removeFromSelesc(DocumentReference value) {
    selesc.remove(value);
  }

  void removeAtIndexFromSelesc(int index) {
    selesc.removeAt(index);
  }

  void updateSelescAtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    selesc[index] = updateFn(_selesc[index]);
  }

  void insertAtIndexInSelesc(int index, DocumentReference value) {
    selesc.insert(index, value);
  }

  double _codigo = 0.0;
  double get codigo => _codigo;
  set codigo(double value) {
    _codigo = value;
  }

  List<DocumentReference> _selec2 = [];
  List<DocumentReference> get selec2 => _selec2;
  set selec2(List<DocumentReference> value) {
    _selec2 = value;
  }

  void addToSelec2(DocumentReference value) {
    selec2.add(value);
  }

  void removeFromSelec2(DocumentReference value) {
    selec2.remove(value);
  }

  void removeAtIndexFromSelec2(int index) {
    selec2.removeAt(index);
  }

  void updateSelec2AtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    selec2[index] = updateFn(_selec2[index]);
  }

  void insertAtIndexInSelec2(int index, DocumentReference value) {
    selec2.insert(index, value);
  }

  List<ProductosStruct> _roduct = [];
  List<ProductosStruct> get roduct => _roduct;
  set roduct(List<ProductosStruct> value) {
    _roduct = value;
  }

  void addToRoduct(ProductosStruct value) {
    roduct.add(value);
  }

  void removeFromRoduct(ProductosStruct value) {
    roduct.remove(value);
  }

  void removeAtIndexFromRoduct(int index) {
    roduct.removeAt(index);
  }

  void updateRoductAtIndex(
    int index,
    ProductosStruct Function(ProductosStruct) updateFn,
  ) {
    roduct[index] = updateFn(_roduct[index]);
  }

  void insertAtIndexInRoduct(int index, ProductosStruct value) {
    roduct.insert(index, value);
  }

  double _PRECIO = 0.0;
  double get PRECIO => _PRECIO;
  set PRECIO(double value) {
    _PRECIO = value;
  }

  double _PRECIOPUBLICO = 0.0;
  double get PRECIOPUBLICO => _PRECIOPUBLICO;
  set PRECIOPUBLICO(double value) {
    _PRECIOPUBLICO = value;
  }

  List<PedidosStruct> _lista = [];
  List<PedidosStruct> get lista => _lista;
  set lista(List<PedidosStruct> value) {
    _lista = value;
  }

  void addToLista(PedidosStruct value) {
    lista.add(value);
  }

  void removeFromLista(PedidosStruct value) {
    lista.remove(value);
  }

  void removeAtIndexFromLista(int index) {
    lista.removeAt(index);
  }

  void updateListaAtIndex(
    int index,
    PedidosStruct Function(PedidosStruct) updateFn,
  ) {
    lista[index] = updateFn(_lista[index]);
  }

  void insertAtIndexInLista(int index, PedidosStruct value) {
    lista.insert(index, value);
  }

  List<DocumentReference> _refcliente = [];
  List<DocumentReference> get refcliente => _refcliente;
  set refcliente(List<DocumentReference> value) {
    _refcliente = value;
  }

  void addToRefcliente(DocumentReference value) {
    refcliente.add(value);
  }

  void removeFromRefcliente(DocumentReference value) {
    refcliente.remove(value);
  }

  void removeAtIndexFromRefcliente(int index) {
    refcliente.removeAt(index);
  }

  void updateRefclienteAtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    refcliente[index] = updateFn(_refcliente[index]);
  }

  void insertAtIndexInRefcliente(int index, DocumentReference value) {
    refcliente.insert(index, value);
  }

  String _mensajecodificado = '';
  String get mensajecodificado => _mensajecodificado;
  set mensajecodificado(String value) {
    _mensajecodificado = value;
  }

  int _bodega = 0;
  int get bodega => _bodega;
  set bodega(int value) {
    _bodega = value;
  }

  NombresStruct _nombreyapellido = NombresStruct();
  NombresStruct get nombreyapellido => _nombreyapellido;
  set nombreyapellido(NombresStruct value) {
    _nombreyapellido = value;
  }

  void updateNombreyapellidoStruct(Function(NombresStruct) updateFn) {
    updateFn(_nombreyapellido);
  }

  int _CODIGORAMDON = 0;
  int get CODIGORAMDON => _CODIGORAMDON;
  set CODIGORAMDON(int value) {
    _CODIGORAMDON = value;
  }

  final _clientesManager = StreamRequestManager<List<ClientesRecord>>();
  Stream<List<ClientesRecord>> clientes({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<ClientesRecord>> Function() requestFn,
  }) =>
      _clientesManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearClientesCache() => _clientesManager.clear();
  void clearClientesCacheKey(String? uniqueKey) =>
      _clientesManager.clearRequest(uniqueKey);
}
