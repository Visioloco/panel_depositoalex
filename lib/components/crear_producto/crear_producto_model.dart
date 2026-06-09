import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'crear_producto_widget.dart' show CrearProductoWidget;
import 'package:flutter/material.dart';

class CrearProductoModel extends FlutterFlowModel<CrearProductoWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for NAME widget.
  FocusNode? nameFocusNode;
  TextEditingController? nameTextController;
  String? Function(BuildContext, String?)? nameTextControllerValidator;
  // State field(s) for categoriadrpod widget.
  String? categoriadrpodValue;
  FormFieldController<String>? categoriadrpodValueController;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // State field(s) for envasee widget.
  String? envaseeValue;
  FormFieldController<String>? envaseeValueController;
  // State field(s) for PRECIO widget.
  FocusNode? precioFocusNode;
  TextEditingController? precioTextController;
  String? Function(BuildContext, String?)? precioTextControllerValidator;
  // State field(s) for PRECIOCLIENTES widget.
  FocusNode? precioclientesFocusNode;
  TextEditingController? precioclientesTextController;
  String? Function(BuildContext, String?)?
      precioclientesTextControllerValidator;
  // State field(s) for CANTIDAD widget.
  FocusNode? cantidadFocusNode;
  TextEditingController? cantidadTextController;
  String? Function(BuildContext, String?)? cantidadTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    textFieldFocusNode?.dispose();
    textController2?.dispose();

    precioFocusNode?.dispose();
    precioTextController?.dispose();

    precioclientesFocusNode?.dispose();
    precioclientesTextController?.dispose();

    cantidadFocusNode?.dispose();
    cantidadTextController?.dispose();
  }
}
