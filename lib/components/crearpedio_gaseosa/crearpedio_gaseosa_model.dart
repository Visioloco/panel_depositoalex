import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'crearpedio_gaseosa_widget.dart' show CrearpedioGaseosaWidget;
import 'package:flutter/material.dart';

class CrearpedioGaseosaModel extends FlutterFlowModel<CrearpedioGaseosaWidget> {
  ///  Local state fields for this component.

  List<ProductoClientesRecord> productSelected = [];
  void addToProductSelected(ProductoClientesRecord item) =>
      productSelected.add(item);
  void removeFromProductSelected(ProductoClientesRecord item) =>
      productSelected.remove(item);
  void removeAtIndexFromProductSelected(int index) =>
      productSelected.removeAt(index);
  void insertAtIndexInProductSelected(int index, ProductoClientesRecord item) =>
      productSelected.insert(index, item);
  void updateProductSelectedAtIndex(
          int index, Function(ProductoClientesRecord) updateFn) =>
      productSelected[index] = updateFn(productSelected[index]);

  ProductosRecord? tmpProductSelected;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Custom Action - convertirBodegaAProductoCliente] action in Button widget.
  List<ProductoClientesRecord>? listpro;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for dropp widget.
  String? droppValue;
  FormFieldController<String>? droppValueController;
  // Stores action output result for [Backend Call - Read Document] action in dropp widget.
  ProductosRecord? mmakl;
  // State field(s) for uno widget.
  FocusNode? unoFocusNode;
  TextEditingController? unoTextController;
  String? Function(BuildContext, String?)? unoTextControllerValidator;
  String? _unoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Añada una Cantidad is required';
    }

    return null;
  }

  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ProductoClientesRecord? newProducts;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  PedidoRecord? pedidocreado;

  @override
  void initState(BuildContext context) {
    unoTextControllerValidator = _unoTextControllerValidator;
  }

  @override
  void dispose() {
    unoFocusNode?.dispose();
    unoTextController?.dispose();
  }
}
