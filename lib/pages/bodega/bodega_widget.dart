import '/backend/backend.dart';
import '/components/abono_copy/abono_copy_widget.dart';
import '/components/noexiste/noexiste_widget.dart';
import '/components/side_bar_nav/side_bar_nav_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'bodega_model.dart';
export 'bodega_model.dart';

// ══════════════════════════════════════
// PALETA UNIFICADA
// ══════════════════════════════════════
class _C {
  static const bg = Color(0xFF09090F);
  static const surface = Color(0xFF111118);
  static const surface2 = Color(0xFF16161F);
  static const surface3 = Color(0xFF1C1C28);
  static const border = Color(0x12FFFFFF);
  static const border2 = Color(0x1FFFFFFF);
  static const amber = Color(0xFFF5A623);
  static const amberDim = Color(0x1FF5A623);
  static const green = Color(0xFF22C55E);
  static const greenDim = Color(0x1A22C55E);
  static const red = Color(0xFFEF4444);
  static const redDim = Color(0x1AEF4444);
  static const blue = Color(0xFF6366F1);
  static const blueDim = Color(0x1A6366F1);
  static const tp = Color(0xFFF1F0F5);
  static const ts = Color(0xFF8B8A9B);
  static const tm = Color(0xFF555468);
}

class BodegaWidget extends StatefulWidget {
  const BodegaWidget({super.key});
  static String routeName = 'Bodega';
  static String routePath = 'bodega';

  @override
  State<BodegaWidget> createState() => _BodegaWidgetState();
}

class _BodegaWidgetState extends State<BodegaWidget> {
  late BodegaModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BodegaModel());
    _model.unoTextController ??= TextEditingController();
    _model.unoFocusNode ??= FocusNode();
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  TextStyle _syne(double size, FontWeight w, Color c) => GoogleFonts.syne(fontSize: size, fontWeight: w, color: c, letterSpacing: -0.3);

  TextStyle _dm(double size, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: size, fontWeight: w, color: c);

  void _toast(String msg, {Color accent = _C.amber}) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: _dm(13, FontWeight.w500, _C.tp)),
      backgroundColor: _C.surface3,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: accent.withOpacity(0.3)),
      ),
      margin: const EdgeInsets.all(20),
      duration: const Duration(milliseconds: 3500),
    ));
  }

  Widget _spinner({double size = 36}) => Center(child: SpinKitRotatingPlain(color: _C.amber, size: size));

  Future<bool> _confirmDialog(String title, String content) async {
    return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: _C.surface2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: _C.border2),
            ),
            title: Text(title, style: _syne(16, FontWeight.w700, _C.tp)),
            content: Text(content, style: _dm(14, FontWeight.w400, _C.ts)),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text('No', style: _dm(13, FontWeight.w500, _C.tm)),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text('Sí', style: _dm(13, FontWeight.w600, _C.amber)),
              ),
            ],
          ),
        ) ??
        false;
  }

  Future<void> _generateTicketWithLoader(List<DocumentReference> refs, String nombre) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: _C.surface2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: _C.border2),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            SpinKitRotatingPlain(color: _C.amber, size: 36),
            const SizedBox(height: 20),
            Text('Generando ticket…', style: _syne(15, FontWeight.w700, _C.tp)),
            const SizedBox(height: 6),
            Text('Esto puede tardar unos segundos', style: _dm(12, FontWeight.w400, _C.ts)),
            const SizedBox(height: 20),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                backgroundColor: _C.surface3,
                valueColor: const AlwaysStoppedAnimation<Color>(_C.amber),
                minHeight: 5,
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );

    try {
      await actions.generarTiquePDFDesdeReferenciasCopy(
        refs,
        '$nombre-Bodega',
        'https://i.ibb.co/jZ1LT6Rq/logoal.png',
      );
      if (mounted) Navigator.of(context, rootNavigator: true).pop();
      _toast('PDF generado correctamente ✓');
    } catch (e) {
      if (mounted) Navigator.of(context, rootNavigator: true).pop();
      _toast('Error al generar PDF: $e', accent: _C.red);
    }
  }

  Widget _statCard(String label, String value, IconData icon, Color accent, Color dim) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _C.border),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(label.toUpperCase(), style: _dm(9, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.9)),
          Icon(icon, color: accent.withOpacity(0.3), size: 18),
        ]),
        const SizedBox(height: 8),
        Text(value, style: _syne(28, FontWeight.w800, accent)),
      ]),
    );
  }

  Widget _proBtn({
    required String label,
    required Color bg,
    required Color fg,
    Color? borderColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(10),
          border: borderColor != null ? Border.all(color: borderColor) : null,
        ),
        child: Text(label, style: _dm(12, FontWeight.w600, fg)),
      ),
    );
  }

  // ════════════════════════════════════════════════════════
  // BUILD
  // ════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: _C.bg,
        appBar: responsiveVisibility(
          context: context,
          tabletLandscape: false,
          desktop: false,
        )
            ? AppBar(
                backgroundColor: _C.surface,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_rounded, color: _C.tp),
                  onPressed: () => context.pop(),
                ),
                title: Text('Bodega', style: _syne(20, FontWeight.w700, _C.tp)),
                centerTitle: true,
                bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(1),
                  child: Container(height: 1, color: _C.border),
                ),
              )
            : null,
        body: SafeArea(
          top: true,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              wrapWithModel(
                model: _model.sideBarNavModel,
                updateCallback: () => safeSetState(() {}),
                child: SideBarNavWidget(sesion: 7),
              ),
              Expanded(
                child: StreamBuilder<List<BodegaRecord>>(
                  stream: queryBodegaRecord(
                    queryBuilder: (q) => q.where('refcliente', isEqualTo: _model.refcliente).where('categoria', isEqualTo: 'ALCOHOL'),
                  ),
                  builder: (context, snapshot) {
                    final bodegaList = snapshot.data ?? [];
                    final isLoading = !snapshot.hasData;

                    return SingleChildScrollView(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _topBar(),
                          const SizedBox(height: 24),
                          _clienteSection(),
                          const SizedBox(height: 24),
                          if (_model.dropDownclientesValue != null && _model.dropDownclientesValue != '') ...[
                            if (isLoading) _spinner() else _statsRow(bodegaList),
                            const SizedBox(height: 24),
                            _productSelector(),
                            const SizedBox(height: 24),
                            if (isLoading) _spinner() else _bodegaTable(bodegaList),
                          ] else
                            _emptyState(),
                          const SizedBox(height: 60),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _topBar() {
    return Row(children: [
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('BODEGA', style: _syne(26, FontWeight.w800, _C.tp).copyWith(letterSpacing: 1.2)),
          const SizedBox(height: 4),
          Text('Gestión de inventario por cliente', style: _dm(13, FontWeight.w400, _C.tm)),
        ]),
      ),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: _C.amberDim,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _C.amber.withOpacity(0.35)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.warehouse_rounded, color: _C.amber, size: 15),
          const SizedBox(width: 6),
          Text('Alcohol', style: _dm(12, FontWeight.w600, _C.amber)),
        ]),
      ),
    ]);
  }

  Widget _clienteSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _C.border),
        boxShadow: [BoxShadow(color: _C.amber.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 4))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(color: _C.amberDim, borderRadius: BorderRadius.circular(9)),
            child: const Icon(Icons.search_rounded, color: _C.amber, size: 18),
          ),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Busca tu cliente', style: _syne(15, FontWeight.w700, _C.tp)),
            Text('Selecciona para ver su bodega', style: _dm(11, FontWeight.w400, _C.tm)),
          ]),
        ]),
        const SizedBox(height: 16),
        Divider(height: 1, color: _C.border2),
        const SizedBox(height: 16),
        StreamBuilder<List<ClientesRecord>>(
          stream: queryClientesRecord(
            queryBuilder: (q) => q.orderBy('nombre', descending: true),
          ),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return _spinner();
            final clientes = snapshot.data!;
            return FlutterFlowDropDown<String>(
              controller: _model.dropDownclientesValueController ??= FormFieldController<String>(null),
              options: clientes.map((e) => e.nombre).toList(),
              onChanged: (val) async {
                safeSetState(() => _model.dropDownclientesValue = val);
                _model.refcliente = await actions.getClientRefByNamee(
                  _model.dropDownclientesValue!,
                );
                _model.clientewhassap = await ClientesRecord.getDocumentOnce(_model.refcliente!);
                FFAppState().nombreyapellido = NombresStruct(
                  nombre: _model.clientewhassap?.nombre,
                  apellido: _model.clientewhassap?.apellido,
                );
                safeSetState(() {});
              },
              width: double.infinity,
              height: 48,
              textStyle: _dm(14, FontWeight.w400, _C.tp),
              hintText: 'Selecciona un cliente…',
              icon: const Icon(Icons.keyboard_arrow_down_rounded, color: _C.ts, size: 22),
              fillColor: _C.surface2,
              elevation: 0,
              borderColor: _C.border2,
              borderWidth: 1,
              borderRadius: 10,
              margin: EdgeInsets.zero,
              hidesUnderline: true,
              isOverButton: false,
              isSearchable: false,
              isMultiSelect: false,
            );
          },
        ),
      ]),
    );
  }

  Widget _statsRow(List<BodegaRecord> list) {
    final totalUnidades = functions.listaTotal(list.map((e) => e.cantidad).toList());
    final totalPrecio = functions.listaTotal(list.map((e) => e.precio).toList());

    return Column(children: [
      Row(children: [
        Expanded(
          child: _statCard('Productos en Bodega', totalUnidades.toString(), Icons.inventory_2_rounded, _C.amber, _C.amberDim),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: _statCard(
            'Valor Total',
            formatNumber(totalPrecio, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
            Icons.monetization_on_rounded,
            _C.green,
            _C.greenDim,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: _statCard('Registros', list.length.toString(), Icons.list_alt_rounded, _C.blue, _C.blueDim),
        ),
      ]),
      const SizedBox(height: 14),
      Row(children: [
        _proBtn(
          label: '🖨️  Ticket Bodega',
          bg: _C.surface,
          fg: _C.ts,
          borderColor: _C.border2,
          onTap: () async {
            final ok = await _confirmDialog('Bodega', '¿Generar la información de bodega en Ticket?');
            if (ok) {
              await _generateTicketWithLoader(
                list.map((e) => e.reference).toList(),
                _model.dropDownclientesValue ?? '',
              );
            }
          },
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () async {
            final ok = await _confirmDialog('WhatsApp', '¿Enviar bodega al WhatsApp?');
            if (ok) {
              _model.url = await actions.generarLinkFactura(
                _model.dropDownclientesValue!,
                _model.clientewhassap!.whatsaap.toString(),
                list.map((e) => e.reference).toList(),
              );
              await launchURL(_model.url!);
            }
            safeSetState(() {});
          },
          child: Container(
            width: 44,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0x1A25D366),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0x3325D366)),
            ),
            child: const Center(
              child: FaIcon(FontAwesomeIcons.whatsapp, color: Color(0xFF25D366), size: 18),
            ),
          ),
        ),
      ]),
    ]);
  }

  Widget _productSelector() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _C.border),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(color: _C.blueDim, borderRadius: BorderRadius.circular(9)),
            child: const Icon(Icons.add_box_rounded, color: _C.blue, size: 18),
          ),
          const SizedBox(width: 12),
          Text('Agregar a Bodega', style: _syne(15, FontWeight.w700, _C.tp)),
        ]),
        const SizedBox(height: 16),
        Divider(height: 1, color: _C.border2),
        const SizedBox(height: 16),
        StatefulBuilder(
          builder: (context, setLocal) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StreamBuilder<List<CategoriaRecord>>(
                  stream: queryCategoriaRecord(
                    queryBuilder: (q) => q.where('nombre', isNotEqualTo: 'GASEOSA'),
                  ),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) return _spinner(size: 24);
                    final cats = snapshot.data!;
                    return Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: cats.map((cat) {
                        final active = _model.choiceChipsValue == cat.nombre;
                        return GestureDetector(
                          onTap: () {
                            _model.droppValue = null;
                            _model.droppValueController?.value = null;
                            _model.tmpProductSelected = null;
                            _model.unoTextController?.clear();
                            setLocal(() => _model.choiceChipsValue = cat.nombre);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 160),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                            decoration: BoxDecoration(
                              color: active ? _C.amber : _C.surface2,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: active ? _C.amber : _C.border2),
                            ),
                            child: Text(
                              cat.nombre,
                              style: _dm(12, FontWeight.w600, active ? Colors.black : _C.ts),
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),
                const SizedBox(height: 16),
                if (_model.choiceChipsValue != null) _addProductRow(setLocal),
              ],
            );
          },
        ),
      ]),
    );
  }

  Widget _addProductRow(StateSetter setLocal) {
    return StreamBuilder<List<ProductosRecord>>(
      stream: queryProductosRecord(
        queryBuilder: (q) => q.where('categoria', isEqualTo: _model.choiceChipsValue).orderBy('nombre', descending: true),
      ),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return _spinner(size: 24);
        final productos = snapshot.data!;

        return Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: 220,
              child: FlutterFlowDropDown<String>(
                controller: _model.droppValueController ??= FormFieldController<String>(null),
                options: List<String>.from(productos.map((e) => e.reference.id).toList()),
                optionLabels: productos.map((e) => e.nombre).toList(),
                onChanged: (val) async {
                  if (val == null || val.isEmpty) return;
                  setLocal(() => _model.droppValue = val);
                  _model.mmakln = await ProductosRecord.getDocumentOnce(functions.returnDocReference(val));
                  _model.tmpProductSelected = _model.mmakln;
                  setLocal(() {});
                },
                width: 220,
                height: 44,
                textStyle: _dm(13, FontWeight.w400, _C.tp),
                hintText: 'Selecciona producto…',
                icon: const Icon(Icons.keyboard_arrow_down_rounded, color: _C.ts, size: 20),
                fillColor: _C.surface2,
                elevation: 0,
                borderColor: _C.border2,
                borderWidth: 1,
                borderRadius: 10,
                margin: EdgeInsets.zero,
                hidesUnderline: true,
                isOverButton: false,
                isSearchable: false,
                isMultiSelect: false,
              ),
            ),
            if (_model.droppValue != null && _model.droppValue != '') ...[
              _infoChip(
                icon: Icons.inventory_rounded,
                label: 'Disponible',
                value: '${_model.tmpProductSelected?.cantidad ?? 0}',
                color: _C.green,
              ),
              _infoChip(
                icon: Icons.attach_money_rounded,
                label: 'Precio',
                value: formatNumber(
                  _model.tmpProductSelected?.preciocliente,
                  formatType: FormatType.decimal,
                  decimalType: DecimalType.periodDecimal,
                ),
                color: _C.blue,
              ),
              SizedBox(
                width: 130,
                height: 44,
                child: TextFormField(
                  controller: _model.unoTextController,
                  focusNode: _model.unoFocusNode,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  style: _dm(14, FontWeight.w400, _C.tp),
                  decoration: InputDecoration(
                    hintText: 'Cantidad…',
                    hintStyle: _dm(13, FontWeight.w400, _C.tm),
                    isDense: true,
                    filled: true,
                    fillColor: _C.surface2,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: _C.border2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: _C.amber.withOpacity(0.5), width: 1.5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: _C.red),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: _C.red, width: 1.5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: _model.unoTextControllerValidator.asValidator(context),
                ),
              ),

              // ── BOTÓN AÑADIR — con lógica upsert ──
              GestureDetector(
                onTap: () async {
                  // 1) Validar cantidad
                  final cantidadStr = _model.unoTextController.text.trim();
                  if (cantidadStr.isEmpty) {
                    _toast('Ingresa una cantidad', accent: _C.red);
                    return;
                  }
                  final cantidad = int.tryParse(cantidadStr);
                  if (cantidad == null || cantidad <= 0) {
                    _toast('Cantidad inválida', accent: _C.red);
                    return;
                  }

                  // 2) Confirmar
                  final ok = await _confirmDialog('Agregar', '¿Desea agregar esta cantidad a la bodega?');
                  if (!ok) return;

                  // 3) Snapshot local ANTES de limpiar
                  final productoSnap = _model.tmpProductSelected;
                  final clienteRef = _model.refcliente;
                  final clienteNombre = _model.dropDownclientesValue ?? '';
                  final nombreProducto = productoSnap?.nombre ?? '';
                  final precioUnitario = (productoSnap?.preciocliente ?? 0).toDouble().round();
                  final precioTotal = precioUnitario * cantidad;

                  try {
                    final bodegaRef = FirebaseFirestore.instance.collection('bodega');
                    final clienteFirestore = clienteRef;

                    // ✅ UPSERT: buscar si ya existe ese producto
                    // para este cliente en bodega
                    final query = await bodegaRef
                        .where('nombre', isEqualTo: nombreProducto)
                        .where('refcliente', isEqualTo: clienteFirestore)
                        .where('categoria', isEqualTo: 'ALCOHOL')
                        .limit(1)
                        .get();

                    if (query.docs.isNotEmpty) {
                      // ✅ Existe → sumar cantidad y precio
                      final doc = query.docs.first;
                      final data = doc.data() as Map<String, dynamic>;
                      final cantActual = (data['cantidad'] ?? 0) as int;
                      final precioActual = (data['precio'] ?? 0) as int;
                      await doc.reference.update({
                        'cantidad': cantActual + cantidad,
                        'precio': precioActual + precioTotal,
                      });
                      _toast('Cantidad sumada en bodega ✓', accent: _C.green);
                    } else {
                      // ✅ No existe → crear nuevo
                      await bodegaRef.add({
                        'nombre': nombreProducto,
                        'refcliente': clienteFirestore,
                        'NOMBRECLIENTE': clienteNombre,
                        'cantidad': cantidad,
                        'precio': precioTotal,
                        'categoria': 'ALCOHOL',
                      });
                      _toast('Producto agregado a bodega ✓', accent: _C.green);
                    }

                    // 4) Resetear después del await exitoso
                    _model.tmpProductSelected = null;
                    _model.droppValue = null;
                    _model.droppValueController?.value = null;
                    _model.unoTextController?.clear();
                    setLocal(() {});
                  } catch (e) {
                    _toast('Error al guardar: $e', accent: _C.red);
                  }
                },
                child: Container(
                  height: 44,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    color: _C.amber,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [BoxShadow(color: _C.amber.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 3))],
                  ),
                  alignment: Alignment.center,
                  child: Text('Añadir a Bodega', style: _dm(12, FontWeight.w700, Colors.black)),
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _infoChip({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label.toUpperCase(), style: _dm(8, FontWeight.w600, color.withOpacity(0.7)).copyWith(letterSpacing: 0.8)),
        const SizedBox(height: 2),
        Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, color: color, size: 13),
          const SizedBox(width: 4),
          Text(value, style: _dm(13, FontWeight.w700, color)),
        ]),
      ]),
    );
  }

  Widget _bodegaTable(List<BodegaRecord> list) {
    if (list.isEmpty) return const NoexisteWidget();

    return Container(
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _C.border),
      ),
      child: Column(children: [
        Container(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: _C.border)),
          ),
          child: Row(children: [
            Text('Inventario en Bodega', style: _syne(15, FontWeight.w700, _C.tp)),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: _C.amberDim,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: _C.amber.withOpacity(0.3)),
              ),
              child: Text('${list.length} registros', style: _dm(11, FontWeight.w600, _C.amber)),
            ),
          ]),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          color: _C.surface2,
          child: Row(children: [
            Expanded(flex: 3, child: _colHead('Producto')),
            Expanded(flex: 2, child: _colHead('Cantidad')),
            Expanded(flex: 2, child: _colHead('Precio Unit.')),
            Expanded(flex: 2, child: _colHead('Total')),
            SizedBox(width: 80, child: _colHead('Acciones')),
          ]),
        ),
        ...list.asMap().entries.map((entry) {
          final i = entry.key;
          final item = entry.value;
          final isLast = i == list.length - 1;
          return _tableRow(item, i, isLast);
        }).toList(),
      ]),
    );
  }

  Widget _colHead(String t) => Text(t.toUpperCase(), style: _dm(9, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.8));

  Widget _tableRow(BodegaRecord item, int i, bool isLast) {
    return Container(
      decoration: BoxDecoration(
        color: i % 2 == 0 ? _C.surface : _C.surface2,
        borderRadius: isLast ? const BorderRadius.vertical(bottom: Radius.circular(16)) : BorderRadius.zero,
        border: isLast ? null : const Border(bottom: BorderSide(color: _C.border)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
      child: Row(children: [
        Expanded(
          flex: 3,
          child: Row(children: [
            Container(
              width: 6,
              height: 6,
              margin: const EdgeInsets.only(right: 10),
              decoration: const BoxDecoration(color: _C.amber, shape: BoxShape.circle),
            ),
            Expanded(
              child: Text(item.nombre, style: _dm(13, FontWeight.w500, _C.tp), overflow: TextOverflow.ellipsis),
            ),
          ]),
        ),
        Expanded(
          flex: 2,
          child: Text('${item.cantidad} unds', style: _dm(13, FontWeight.w400, _C.ts)),
        ),
        Expanded(
          flex: 2,
          child: Text(
            formatNumber(
              item.cantidad > 0 ? item.precio / item.cantidad : 0,
              formatType: FormatType.decimal,
              decimalType: DecimalType.periodDecimal,
            ),
            style: _dm(13, FontWeight.w400, _C.ts),
          ),
        ),
        Expanded(
          flex: 2,
          child: Text(
            formatNumber(item.precio, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
            style: _syne(13, FontWeight.w700, _C.green),
          ),
        ),
        SizedBox(
          width: 80,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _iconBtn(
                icon: FontAwesomeIcons.penToSquare,
                color: _C.blue,
                dim: _C.blueDim,
                onTap: () async {
                  await showDialog(
                    context: context,
                    builder: (ctx) => Dialog(
                      elevation: 0,
                      insetPadding: EdgeInsets.zero,
                      backgroundColor: Colors.transparent,
                      child: GestureDetector(
                        onTap: () => FocusScope.of(ctx).unfocus(),
                        child: AbonoCopyWidget(
                          nombre: '',
                          numero: 0.0,
                          cantidad: item.cantidad.toDouble(),
                          precio: item.precio.toDouble(),
                          refpedido: item.reference,
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(width: 6),
              _iconBtn(
                icon: Icons.delete_outline_rounded,
                color: _C.red,
                dim: _C.redDim,
                onTap: () async {
                  final ok = await _confirmDialog('Eliminar', '¿Eliminar este registro de bodega?');
                  if (ok) await item.reference.delete();
                },
              ),
            ],
          ),
        ),
      ]),
    );
  }

  Widget _iconBtn({
    required dynamic icon,
    required Color color,
    required Color dim,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: dim,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Center(
          child: icon is IconData ? Icon(icon, size: 14, color: color) : FaIcon(icon as IconData, size: 13, color: color),
        ),
      ),
    );
  }

  Widget _emptyState() {
    return Container(
      padding: const EdgeInsets.all(48),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _C.border),
      ),
      child: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.warehouse_outlined, size: 52, color: _C.tm),
          const SizedBox(height: 14),
          Text('Selecciona un cliente', style: _syne(16, FontWeight.w700, _C.ts)),
          const SizedBox(height: 6),
          Text('Para ver y gestionar su inventario de bodega', style: _dm(13, FontWeight.w400, _C.tm), textAlign: TextAlign.center),
        ]),
      ),
    );
  }
}
