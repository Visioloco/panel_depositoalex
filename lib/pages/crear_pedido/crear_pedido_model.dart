import '/backend/backend.dart';
import '/components/side_bar_nav/side_bar_nav_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'crear_pedido_widget.dart' show CrearPedidoWidget;
import 'package:flutter/material.dart';

class CrearPedidoModel extends FlutterFlowModel<CrearPedidoWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for sideBarNav component.
  late SideBarNavModel sideBarNavModel;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Stores action output result for [Custom Action - consolidarPedidosYCrearNuevoALCOHOL] action in Button widget.
  DocumentReference? listaproduuct;
  // Stores action output result for [Custom Action - generarFacturaDesdeReferencias] action in Icon widget.
  String? link;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<BodegaRecord>? bodega;
  // Stores action output result for [Custom Action - consolidarPedidosYCrearNuevoGASEOSA] action in Button widget.
  DocumentReference? listaproduuctT;
  // Stores action output result for [Custom Action - generarFacturaDesdeReferencias] action in Icon widget.
  String? link2;
  // Stores action output result for [Firestore Query - Query a collection] action in GASEOSA widget.
  List<BodegaRecord>? bodegaT;

  @override
  void initState(BuildContext context) {
    sideBarNavModel = createModel(context, () => SideBarNavModel());
  }

  @override
  void dispose() {
    sideBarNavModel.dispose();
    tabBarController?.dispose();
  }
}
