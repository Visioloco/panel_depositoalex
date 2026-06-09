import '/flutter_flow/flutter_flow_util.dart';
import 'gaseosaanadir_widget.dart' show GaseosaanadirWidget;
import 'package:flutter/material.dart';

class GaseosaanadirModel extends FlutterFlowModel<GaseosaanadirWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Custom Action - upsertBodega] action in Button widget.
  String? resultadoBodega;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
