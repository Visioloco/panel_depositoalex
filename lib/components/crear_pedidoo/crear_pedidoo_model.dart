import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'crear_pedidoo_widget.dart' show CrearPedidooWidget;
import 'package:flutter/material.dart';

class CrearPedidooModel extends FlutterFlowModel<CrearPedidooWidget> {
  ///  Local state fields for this component.

  List<ProductoClientesRecord> productSelected = [];
  void addToProductSelected(ProductoClientesRecord item) => productSelected.add(item);
  void removeFromProductSelected(ProductoClientesRecord item) => productSelected.remove(item);
  void removeAtIndexFromProductSelected(int index) => productSelected.removeAt(index);
  void insertAtIndexInProductSelected(int index, ProductoClientesRecord item) => productSelected.insert(index, item);
  void updateProductSelectedAtIndex(int index, Function(ProductoClientesRecord) updateFn) =>
      productSelected[index] = updateFn(productSelected[index]);

  ProductosRecord? tmpProductSelected;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();

  // Stores action output result for [Custom Action - convertirBodegaAProductoCliente]
  List<ProductoClientesRecord>? listpro;

  // ── ChoiceChips ──────────────────────────────────────────
  // El controller se inicializa con [] (sin selección) en lugar de null,
  // así el getter funciona desde el primer build.
  FormFieldController<List<String>>? choiceChipsValueController;

  String? get choiceChipsValue => choiceChipsValueController?.value?.firstOrNull;

  set choiceChipsValue(String? val) {
    // Inicializa el controller si todavía no existe
    choiceChipsValueController ??= FormFieldController<List<String>>([]);
    choiceChipsValueController!.value = val != null ? [val] : [];
  }

  // ── Dropdown de productos ────────────────────────────────
  // Arranca en null para que FlutterFlowDropDown muestre el hint text
  // y no quede "pegado" en un valor vacío.
  String? droppValue;
  FormFieldController<String>? droppValueController;

  // Resultado del Read Document al seleccionar en el dropdown
  ProductosRecord? mmakl;

  // ── Campo de cantidad ────────────────────────────────────
  FocusNode? unoFocusNode;
  TextEditingController? unoTextController;
  String? Function(BuildContext, String?)? unoTextControllerValidator;

  String? _unoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.trim().isEmpty) {
      return 'Ingresa una cantidad';
    }
    final qty = int.tryParse(val.trim());
    if (qty == null || qty <= 0) {
      return 'Cantidad inválida';
    }
    return null;
  }

  // ── Resultados de creación ───────────────────────────────
  ProductoClientesRecord? newProducts;
  PedidoRecord? pedidocreado;

  @override
  void initState(BuildContext context) {
    unoTextControllerValidator = _unoTextControllerValidator;
    // Inicializar el controller de categorías vacío para evitar NPE en el getter
    choiceChipsValueController ??= FormFieldController<List<String>>([]);
  }

  @override
  void dispose() {
    unoFocusNode?.dispose();
    unoTextController?.dispose();
    choiceChipsValueController?.dispose();
    droppValueController?.dispose();
  }
}
