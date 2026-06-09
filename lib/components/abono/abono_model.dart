import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'abono_widget.dart' show AbonoWidget;
import 'package:flutter/material.dart';

class AbonoModel extends FlutterFlowModel<AbonoWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;

  // Declarado directamente (no nullable con late assignment)
  // para evitar que el TextFormField lo lea como null antes de initState.
  String? Function(BuildContext, String?) textControllerValidator = _textControllerValidatorImpl;

  static String? _textControllerValidatorImpl(BuildContext context, String? val) {
    if (val == null || val.trim().isEmpty) {
      return 'Ingresa un monto';
    }
    final n = double.tryParse(val.trim());
    if (n == null || n < 0) {
      return 'Monto inválido';
    }
    return null;
  }

  // Stores action output result for [Backend Call - Read Document]
  PedidoRecord? rodcto;

  // Stores action output result for [Custom Action - generarFacturaDesdeReferencias]
  String? link4;

  @override
  void initState(BuildContext context) {
    // El validador ya está asignado en la declaración; nada extra aquí.
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
