import '/backend/backend.dart';
import '/components/side_bar_nav/side_bar_nav_widget.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'bodega_widget.dart' show BodegaWidget;
import 'package:flutter/material.dart';

class BodegaModel extends FlutterFlowModel<BodegaWidget> {
  ///  Local state fields for this page.

  DocumentReference? guardar;

  List<ProductoClientesRecord> productSelected = [];
  void addToProductSelected(ProductoClientesRecord item) => productSelected.add(item);
  void removeFromProductSelected(ProductoClientesRecord item) => productSelected.remove(item);
  void removeAtIndexFromProductSelected(int index) => productSelected.removeAt(index);
  void insertAtIndexInProductSelected(int index, ProductoClientesRecord item) => productSelected.insert(index, item);
  void updateProductSelectedAtIndex(int index, Function(ProductoClientesRecord) updateFn) =>
      productSelected[index] = updateFn(productSelected[index]);

  ProductosRecord? tmpProductSelected;

  ///  State fields for stateful widgets in this page.

  // Model for sideBarNav component.
  late SideBarNavModel sideBarNavModel;

  // State field(s) for DropDownclientes widget.
  String? dropDownclientesValue;
  FormFieldController<String>? dropDownclientesValueController;

  // Stores action output result for [Custom Action - getClientRefByNamee]
  DocumentReference? refcliente;

  // Stores action output result for [Backend Call - Read Document]
  ClientesRecord? clientewhassap;

  // ✅ State field(s) para ChoiceChips — controller inicializado en initState
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue => choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) => choiceChipsValueController?.value = val != null ? [val] : [];

  // Stores action output result para generarLinkFactura
  String? url;

  // State field(s) for dropp widget.
  String? droppValue;
  FormFieldController<String>? droppValueController;

  // Stores action output result for [Backend Call - Read Document] dropp widget.
  ProductosRecord? mmakln;

  // State field(s) for uno widget.
  FocusNode? unoFocusNode;
  TextEditingController? unoTextController;
  String? Function(BuildContext, String?)? unoTextControllerValidator;

  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController = FlutterFlowDataTableController<BodegaRecord>();

  @override
  void initState(BuildContext context) {
    sideBarNavModel = createModel(context, () => SideBarNavModel());

    // ✅ INICIALIZAR el controller de choiceChips — sin esto el getter
    // siempre devuelve null y el setter no hace nada
    choiceChipsValueController = FormFieldController<List<String>>(null);
  }

  @override
  void dispose() {
    sideBarNavModel.dispose();
    unoFocusNode?.dispose();
    unoTextController?.dispose();
    paginatedDataTableController.dispose();
  }
}
