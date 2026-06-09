import '/flutter_flow/flutter_flow_util.dart';
import 'abonoalpedido_copy_widget.dart' show AbonoalpedidoCopyWidget;
import 'package:flutter/material.dart';

class AbonoalpedidoCopyModel extends FlutterFlowModel<AbonoalpedidoCopyWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Custom Action - upsertBodegaCopy] action in Button widget.
  String? resultadoBodega;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
