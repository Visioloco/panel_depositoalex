import '/backend/backend.dart';
import '/components/side_bar_nav/side_bar_nav_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'crearclientes_widget.dart' show CrearclientesWidget;
import 'package:flutter/material.dart';

class CrearclientesModel extends FlutterFlowModel<CrearclientesWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for sideBarNav component.
  late SideBarNavModel sideBarNavModel;
  // State field(s) for nombre widget.
  FocusNode? nombreFocusNode;
  TextEditingController? nombreTextController;
  String? Function(BuildContext, String?)? nombreTextControllerValidator;
  String? _nombreTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Dato Requerido';
    }

    return null;
  }

  // State field(s) for whassapp widget.
  FocusNode? whassappFocusNode;
  TextEditingController? whassappTextController;
  String? Function(BuildContext, String?)? whassappTextControllerValidator;
  String? _whassappTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Dato Requerido';
    }

    return null;
  }

  // Stores action output result for [Custom Action - crearUsuarioCompleto] action in Button widget.
  DocumentReference? mm;
  // Stores action output result for [Custom Action - urlWhatsAppCredenciales] action in Button widget.
  String? urldatos;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  List<ClientesRecord> simpleSearchResults = [];

  @override
  void initState(BuildContext context) {
    sideBarNavModel = createModel(context, () => SideBarNavModel());
    nombreTextControllerValidator = _nombreTextControllerValidator;
    whassappTextControllerValidator = _whassappTextControllerValidator;
  }

  @override
  void dispose() {
    sideBarNavModel.dispose();
    nombreFocusNode?.dispose();
    nombreTextController?.dispose();

    whassappFocusNode?.dispose();
    whassappTextController?.dispose();

    textFieldFocusNode?.dispose();
    textController3?.dispose();
  }
}
