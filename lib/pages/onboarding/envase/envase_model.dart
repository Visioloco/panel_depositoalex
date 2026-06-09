import '/backend/backend.dart';
import '/components/side_bar_nav/side_bar_nav_widget.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'envase_widget.dart' show EnvaseWidget;
import 'package:flutter/material.dart';

class EnvaseModel extends FlutterFlowModel<EnvaseWidget> {
  ///  Local state fields for this page.

  DocumentReference? guardar;

  ///  State fields for stateful widgets in this page.

  // Model for sideBarNav component.
  late SideBarNavModel sideBarNavModel;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<EnvaseRecord>();

  @override
  void initState(BuildContext context) {
    sideBarNavModel = createModel(context, () => SideBarNavModel());
  }

  @override
  void dispose() {
    sideBarNavModel.dispose();
    paginatedDataTableController.dispose();
  }
}
