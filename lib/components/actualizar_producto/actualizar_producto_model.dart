import '/flutter_flow/flutter_flow_util.dart';
import 'actualizar_producto_widget.dart' show ActualizarProductoWidget;
import 'package:flutter/material.dart';

class ActualizarProductoModel
    extends FlutterFlowModel<ActualizarProductoWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for publico widget.
  FocusNode? publicoFocusNode;
  TextEditingController? publicoTextController;
  String? Function(BuildContext, String?)? publicoTextControllerValidator;
  // State field(s) for precio widget.
  FocusNode? precioFocusNode;
  TextEditingController? precioTextController;
  String? Function(BuildContext, String?)? precioTextControllerValidator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    publicoFocusNode?.dispose();
    publicoTextController?.dispose();

    precioFocusNode?.dispose();
    precioTextController?.dispose();

    textFieldFocusNode?.dispose();
    textController3?.dispose();
  }
}
