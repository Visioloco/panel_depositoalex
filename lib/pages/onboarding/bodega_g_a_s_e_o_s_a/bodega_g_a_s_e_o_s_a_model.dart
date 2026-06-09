import '/backend/backend.dart';
import '/components/side_bar_nav/side_bar_nav_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'bodega_g_a_s_e_o_s_a_widget.dart' show BodegaGASEOSAWidget;
import 'package:flutter/material.dart';

class BodegaGASEOSAModel extends FlutterFlowModel<BodegaGASEOSAWidget> {
  // ── Estado local de la pagina ──────────────────────────

  ProductosRecord? tmpProductSelected;

  // ── SideBar ────────────────────────────────────────────
  late SideBarNavModel sideBarNavModel;

  // ── Dropdown clientes ──────────────────────────────────
  String? dropDownclientesValue;
  FormFieldController<String>? dropDownclientesValueController;

  // Resultado de getClientRefByNamee
  DocumentReference? refcliente;

  // Datos del cliente seleccionado (para WhatsApp)
  ClientesRecord? clientewhassap;

  // ── Choice chips de categoria ──────────────────────────
  // Valor simple: se lee/escribe directo como String?
  // El StatefulBuilder en el widget llama setLocal(() => _model.choiceChipsValue = ...)
  String? choiceChipsValue;

  // ── URL generada para WhatsApp ─────────────────────────
  String? url;

  // ── Dropdown producto ──────────────────────────────────
  String? droppValue;
  FormFieldController<String>? droppValueController;

  // Documento leido del producto seleccionado
  ProductosRecord? mmakln;

  // ── Campo cantidad ─────────────────────────────────────
  FocusNode? unoFocusNode;
  TextEditingController? unoTextController;
  String? Function(BuildContext, String?)? unoTextControllerValidator;

  @override
  void initState(BuildContext context) {
    sideBarNavModel = createModel(context, () => SideBarNavModel());
  }

  @override
  void dispose() {
    sideBarNavModel.dispose();
    unoFocusNode?.dispose();
    unoTextController?.dispose();
  }
}
