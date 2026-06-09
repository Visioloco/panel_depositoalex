import '/backend/backend.dart';
import '/components/abono/abono_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'crearpedio_gaseosa_model.dart';
export 'crearpedio_gaseosa_model.dart';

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

class CrearpedioGaseosaWidget extends StatefulWidget {
  const CrearpedioGaseosaWidget({
    super.key,
    required this.ref,
    required this.nombre,
    required this.numero,
    required this.bodega,
    required this.idonesignal,
  });

  final DocumentReference? ref;
  final String? nombre;
  final int? numero;
  final List<DocumentReference>? bodega;
  final String? idonesignal;

  @override
  State<CrearpedioGaseosaWidget> createState() => _CrearpedioGaseosaWidgetState();
}

class _CrearpedioGaseosaWidgetState extends State<CrearpedioGaseosaWidget> {
  late CrearpedioGaseosaModel _model;

  // ── estado LOCAL (no depende del modelo) ──────────────
  String? _categoriaSeleccionada; // chip seleccionado
  String? _dropdownValue; // id del producto en dropdown
  ProductosRecord? _prodSeleccionado; // doc del producto
  final TextEditingController _cantCtrl = TextEditingController();
  final FocusNode _cantFocus = FocusNode();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool? _bodegaState;
  bool _overlayVisible = false;
  String _overlayTitle = '';
  String _overlaySubtitle = '';

  // lista de productos ya añadidos al pedido
  final List<ProductoClientesRecord> _items = [];

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CrearpedioGaseosaModel());
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _cantCtrl.dispose();
    _cantFocus.dispose();
    _model.maybeDispose();
    super.dispose();
  }

  // ── helpers ────────────────────────────────────────────
  TextStyle _syne(double s, FontWeight w, Color c) => GoogleFonts.syne(fontSize: s, fontWeight: w, color: c, letterSpacing: -0.3);
  TextStyle _dm(double s, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: s, fontWeight: w, color: c);

  Widget _spinner() => Center(
        child: SizedBox(
          width: 40,
          height: 40,
          child: SpinKitRotatingPlain(color: _C.blue, size: 40),
        ),
      );

  void _toast(String msg) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(
        content: Text(msg, style: _dm(13, FontWeight.w500, _C.tp)),
        backgroundColor: _C.surface3,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: Color(0x4DF5A623)),
        ),
        margin: const EdgeInsets.all(20),
        duration: const Duration(milliseconds: 3000),
      ));
  }

  Widget _ghostBtn(String label, IconData icon, Color accent, VoidCallback onTap, {Key? key}) {
    return GestureDetector(
      key: key,
      onTap: onTap,
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: accent.withOpacity(0.08),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: accent.withOpacity(0.25)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, color: accent, size: 15),
          const SizedBox(width: 6),
          Text(label, style: _dm(12, FontWeight.w600, accent)),
        ]),
      ),
    );
  }

  Future<bool> _confirmDialog(String title, String content) async {
    return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: _C.surface2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: _C.border),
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
                child: Text('Sí', style: _dm(13, FontWeight.w600, _C.blue)),
              ),
            ],
          ),
        ) ??
        false;
  }

  // ── overlay bloqueante ─────────────────────────────────
  Widget _buildLoadingOverlay() {
    return Positioned.fill(
      child: AnimatedOpacity(
        opacity: _overlayVisible ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 300),
        child: IgnorePointer(
          ignoring: !_overlayVisible,
          child: Container(
            color: const Color(0xE609090F),
            child: Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: _C.blue.withOpacity(0.15), width: 1.5),
                  ),
                  child: Center(
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _C.blueDim,
                        border: Border.all(color: _C.blue.withOpacity(0.3), width: 1),
                      ),
                      child: Center(child: SpinKitRotatingPlain(color: _C.blue, size: 32)),
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                Text(_overlayTitle, style: _syne(20, FontWeight.w800, _C.tp), textAlign: TextAlign.center),
                const SizedBox(height: 8),
                Text(_overlaySubtitle, style: _dm(13, FontWeight.w400, _C.ts), textAlign: TextAlign.center),
                const SizedBox(height: 32),
                SizedBox(
                  width: 180,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: const LinearProgressIndicator(
                      backgroundColor: _C.surface3,
                      color: _C.blue,
                      minHeight: 3,
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  // ── traer bodega ───────────────────────────────────────
  Future<void> _traerBodega() async {
    if (_bodegaState != null) return;
    setState(() {
      _bodegaState = true;
      _overlayTitle = 'Trayendo Bodega';
      _overlaySubtitle = 'Convirtiendo productos\npara el pedido…';
      _overlayVisible = true;
    });
    try {
      final bodegasFiltradas = <DocumentReference>[];
      for (final ref in widget.bodega!) {
        final doc = await BodegaRecord.getDocumentOnce(ref);
        if (doc.categoria == 'GASEOSA') bodegasFiltradas.add(ref);
      }
      if (bodegasFiltradas.isEmpty) throw Exception('No hay productos de GASEOSA en bodega');

      final result = await actions.convertirBodegaAProductoCliente(bodegasFiltradas, widget.ref!);
      if (result == null || result.isEmpty) throw Exception('La bodega está vacía');

      if (!mounted) return;
      setState(() {
        _items.addAll(result.cast<ProductoClientesRecord>());
        _bodegaState = false;
        _overlayVisible = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _bodegaState = null;
        _overlayVisible = false;
      });
      _toast('Error al traer bodega — $e');
    }
  }

  // ════════════════════════════════════════════════════════
  // BUILD
  // ════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();
    return Form(
      key: _formKey,
      child: Stack(children: [
        Container(
          color: _C.bg,
          child: Column(children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildCategorias(),
                    const SizedBox(height: 20),
                    // ← condición sobre variable LOCAL, no del modelo
                    if (_categoriaSeleccionada != null) _buildProductSelector(),
                    const SizedBox(height: 20),
                    _buildProductTable(),
                    const SizedBox(height: 20),
                    _buildCreateButton(),
                  ],
                ),
              ),
            ),
          ]),
        ),
        _buildLoadingOverlay(),
      ]),
    );
  }

  // ── header ─────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: const BoxDecoration(
        color: _C.surface,
        border: Border(bottom: BorderSide(color: _C.border)),
      ),
      child: Row(children: [
        GestureDetector(
          onTap: () => context.safePop(),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: _C.surface3,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: _C.border),
            ),
            child: const Icon(Icons.arrow_back_rounded, color: _C.ts, size: 18),
          ),
        ),
        const SizedBox(width: 16),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Crear Pedido', style: _syne(20, FontWeight.w800, _C.tp)),
          Text('Gaseosa · ${widget.nombre ?? ''}', style: _dm(12, FontWeight.w400, _C.tm)),
        ]),
        const Spacer(),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: _bodegaState == false
              ? Container(
                  key: const ValueKey('done'),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: _C.greenDim,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: _C.green.withOpacity(0.25)),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.check_circle_rounded, color: _C.green, size: 14),
                    const SizedBox(width: 6),
                    Text('Bodega cargada', style: _dm(12, FontWeight.w600, _C.green)),
                  ]),
                )
              : _bodegaState == true
                  ? Container(
                      key: const ValueKey('loading'),
                      height: 36,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: _C.blue.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: _C.blue.withOpacity(0.25)),
                      ),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        SizedBox(
                          width: 13,
                          height: 13,
                          child: CircularProgressIndicator(strokeWidth: 2, color: _C.blue),
                        ),
                        const SizedBox(width: 8),
                        Text('Trayendo…', style: _dm(12, FontWeight.w600, _C.blue)),
                      ]),
                    )
                  : _ghostBtn('Traer Bodega', Icons.inventory_2_rounded, _C.blue, _traerBodega, key: const ValueKey('idle')),
        ),
      ]),
    );
  }

  // ── chips de categoría ─────────────────────────────────
  Widget _buildCategorias() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('CATEGORÍA', style: _dm(10, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.8)),
      const SizedBox(height: 10),
      StreamBuilder<List<CategoriaRecord>>(
        stream: queryCategoriaRecord(
          queryBuilder: (q) => q.where('nombre', isEqualTo: 'GASEOSA'),
        ),
        builder: (_, snap) {
          if (!snap.hasData) return _spinner();
          final cats = snap.data!;
          return Wrap(
            spacing: 8,
            runSpacing: 8,
            children: cats.map((cat) {
              final selected = _categoriaSeleccionada == cat.nombre;
              return GestureDetector(
                onTap: () {
                  // ← setState directo sobre variable local
                  setState(() {
                    _categoriaSeleccionada = cat.nombre;
                    _dropdownValue = null;
                    _prodSeleccionado = null;
                    _cantCtrl.clear();
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: selected ? _C.blue : _C.surface2,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: selected ? _C.blue : _C.border2),
                    boxShadow: selected ? [BoxShadow(color: _C.blue.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 3))] : null,
                  ),
                  child: Text(cat.nombre, style: _dm(13, FontWeight.w600, selected ? Colors.white : _C.ts)),
                ),
              );
            }).toList(),
          );
        },
      ),
    ]);
  }

  // ── selector de producto ───────────────────────────────
  Widget _buildProductSelector() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _C.border),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(width: 6, height: 6, decoration: const BoxDecoration(color: _C.blue, shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Text(_categoriaSeleccionada ?? '', style: _syne(15, FontWeight.w700, _C.blue)),
        ]),
        const SizedBox(height: 4),
        Text('Selecciona el producto y la cantidad a agregar', style: _dm(11, FontWeight.w400, _C.tm)),
        const SizedBox(height: 16),
        StreamBuilder<List<ProductosRecord>>(
          key: ValueKey(_categoriaSeleccionada),
          stream: queryProductosRecord(
            queryBuilder: (q) => q.where('categoria', isEqualTo: _categoriaSeleccionada).orderBy('nombre', descending: true),
          ),
          builder: (_, snap) {
            if (!snap.hasData) {
              return const SizedBox(
                height: 44,
                child: Center(child: LinearProgressIndicator(color: _C.blue, backgroundColor: _C.surface2)),
              );
            }
            final prods = snap.data!;
            if (prods.isEmpty) {
              return Container(
                height: 44,
                alignment: Alignment.centerLeft,
                child: Text('No hay productos en esta categoría', style: _dm(13, FontWeight.w400, _C.tm)),
              );
            }

            return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // ── dropdown ────────────────────────────────
              Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                Expanded(
                  child: Container(
                    height: 44,
                    decoration: BoxDecoration(
                      color: _C.surface2,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: _C.border2),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: DropdownButton<String>(
                      value: _dropdownValue,
                      isExpanded: true,
                      dropdownColor: _C.surface2,
                      menuMaxHeight: 320,
                      underline: const SizedBox.shrink(), // ← sin línea inferior
                      icon: const Icon(Icons.keyboard_arrow_down_rounded, color: _C.ts, size: 20),
                      hint: Text('Seleccionar producto…', style: _dm(13, FontWeight.w400, _C.tm)),
                      style: _dm(13, FontWeight.w500, _C.tp),
                      items: prods.map((prod) {
                        return DropdownMenuItem<String>(
                          value: prod.reference.id,
                          child: Text(prod.nombre, style: _dm(13, FontWeight.w500, _C.tp), overflow: TextOverflow.ellipsis),
                        );
                      }).toList(),
                      onChanged: (val) async {
                        if (val == null) return;
                        // 1) actualizar dropdown inmediatamente
                        setState(() {
                          _dropdownValue = val;
                          _prodSeleccionado = null;
                        });
                        // 2) cargar doc del producto
                        final doc = await ProductosRecord.getDocumentOnce(
                          functions.returnDocReference(val),
                        );
                        if (!mounted) return;
                        setState(() => _prodSeleccionado = doc);
                      },
                    ),
                  ),
                ),
                // chips de info
                if (_prodSeleccionado != null) ...[
                  const SizedBox(width: 12),
                  _infoChip(Icons.inventory_2_outlined, '${_prodSeleccionado!.cantidad} uds', _C.blue),
                  const SizedBox(width: 8),
                  _infoChip(
                    Icons.attach_money_rounded,
                    formatNumber(_prodSeleccionado!.preciocliente, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
                    _C.green,
                  ),
                ],
              ]),

              // ── cantidad + botón añadir ──────────────────
              if (_dropdownValue != null && _prodSeleccionado != null) ...[
                const SizedBox(height: 14),
                Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                  SizedBox(
                    width: 140,
                    height: 44,
                    child: TextFormField(
                      controller: _cantCtrl,
                      focusNode: _cantFocus,
                      keyboardType: TextInputType.number,
                      style: _dm(13, FontWeight.w500, _C.tp),
                      cursorColor: _C.blue,
                      decoration: InputDecoration(
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        hintText: 'Cantidad',
                        hintStyle: _dm(13, FontWeight.w400, _C.tm),
                        filled: true,
                        fillColor: _C.surface2,
                        enabledBorder:
                            OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _C.border2)),
                        focusedBorder:
                            OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _C.blue)),
                        errorBorder:
                            OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _C.red)),
                        focusedErrorBorder:
                            OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _C.red)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  _ghostBtn('Añadir a la lista', Icons.add_rounded, _C.blue, _addProduct),
                ]),
              ],
            ]);
          },
        ),
      ]),
    );
  }

  // ── añadir producto a la lista ─────────────────────────
  Future<void> _addProduct() async {
    if (_prodSeleccionado == null) {
      _toast('Selecciona un producto primero');
      return;
    }
    if (_prodSeleccionado!.cantidad <= 0) {
      _toast('Sin stock disponible');
      return;
    }
    if (_cantCtrl.text.trim().isEmpty) {
      _toast('Ingresa una cantidad');
      return;
    }

    final qty = int.tryParse(_cantCtrl.text.trim());
    if (qty == null || qty <= 0) {
      _toast('Cantidad inválida');
      return;
    }
    if (qty > _prodSeleccionado!.cantidad) {
      _toast('Stock insuficiente — disponible: ${_prodSeleccionado!.cantidad}');
      return;
    }

    final docRef = ProductoClientesRecord.collection.doc();
    final data = createProductoClientesRecordData(
      nombre: _prodSeleccionado!.nombre,
      cantidad: qty,
      precio: _prodSeleccionado!.preciocliente * qty,
      ref: widget.ref,
      fecha: getCurrentTimestamp,
      ideproduct: _prodSeleccionado!.reference,
      envase: _prodSeleccionado!.envase,
    );
    await docRef.set(data);

    await _prodSeleccionado!.reference.update({
      ...mapToFirestore({'cantidad': FieldValue.increment(-qty)}),
    });

    final newItem = ProductoClientesRecord.getDocumentFromData(data, docRef);

    setState(() {
      _items.add(newItem);
      // resetear selector para poder añadir otro producto
      _dropdownValue = null;
      _prodSeleccionado = null;
      _cantCtrl.clear();
    });
    _toast('Producto añadido ✓');
  }

  // ── tabla de productos seleccionados ───────────────────
  Widget _buildProductTable() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Text('Productos seleccionados', style: _syne(15, FontWeight.w700, _C.tp)),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: _C.blueDim,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _C.blue.withOpacity(0.25)),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Text('Total  ', style: _dm(11, FontWeight.w500, _C.ts)),
            Text(
              formatNumber(functions.sumarPedido(_items), formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
              style: _syne(13, FontWeight.w800, _C.blue),
            ),
          ]),
        ),
      ]),
      const SizedBox(height: 10),
      if (_items.isEmpty)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 32),
          decoration: BoxDecoration(color: _C.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: _C.border)),
          child: Column(children: [
            const Icon(Icons.local_drink_outlined, color: _C.tm, size: 32),
            const SizedBox(height: 8),
            Text('Sin productos aún', style: _dm(13, FontWeight.w400, _C.tm)),
          ]),
        )
      else
        Column(children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
            decoration: const BoxDecoration(
              color: _C.surface2,
              borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
              border: Border(top: BorderSide(color: _C.border), left: BorderSide(color: _C.border), right: BorderSide(color: _C.border)),
            ),
            child: Row(children: [
              Expanded(flex: 4, child: _headTxt('Producto')),
              Expanded(flex: 2, child: _headTxt('Cantidad')),
              Expanded(flex: 2, child: _headTxt('Precio')),
              const SizedBox(width: 36),
            ]),
          ),
          ..._items.asMap().entries.map((e) => _tableRow(e.value, e.key == _items.length - 1)),
        ]),
    ]);
  }

  Widget _headTxt(String t) => Text(t.toUpperCase(), style: _dm(10, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.8));

  Widget _tableRow(ProductoClientesRecord item, bool isLast) {
    return Container(
      decoration: BoxDecoration(
        color: _C.surface,
        border: const Border(left: BorderSide(color: _C.border), right: BorderSide(color: _C.border), bottom: BorderSide(color: _C.border)),
        borderRadius: isLast ? const BorderRadius.vertical(bottom: Radius.circular(10)) : BorderRadius.zero,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(children: [
        Expanded(
          flex: 4,
          child: Row(children: [
            Container(
                width: 6,
                height: 6,
                margin: const EdgeInsets.only(right: 8),
                decoration: const BoxDecoration(color: _C.blue, shape: BoxShape.circle)),
            Expanded(child: Text(item.nombre, style: _dm(13, FontWeight.w500, _C.tp), overflow: TextOverflow.ellipsis)),
          ]),
        ),
        Expanded(flex: 2, child: Text('${item.cantidad} uds', style: _dm(13, FontWeight.w400, _C.ts))),
        Expanded(
          flex: 2,
          child: Text(
            formatNumber(item.precio, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
            style: _dm(13, FontWeight.w500, _C.tp),
          ),
        ),
        GestureDetector(
          onTap: () async {
            final ok = await _confirmDialog('Eliminar Producto', '¿Desea eliminar este producto?');
            if (!ok) return;
            if (item.ideproduct != null) {
              await item.ideproduct!.update({
                ...mapToFirestore({'cantidad': FieldValue.increment(item.cantidad)}),
              });
            }
            await item.reference.delete();
            setState(() => _items.remove(item));
          },
          child: Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
                color: _C.redDim, borderRadius: BorderRadius.circular(6), border: Border.all(color: _C.red.withOpacity(0.25))),
            child: const Icon(Icons.delete_rounded, color: _C.red, size: 14),
          ),
        ),
      ]),
    );
  }

  // ── botón crear pedido ─────────────────────────────────
  Widget _buildCreateButton() {
    final hasItems = _items.isNotEmpty;
    return StreamBuilder<List<BodegaRecord>>(
      stream: queryBodegaRecord(
        queryBuilder: (q) =>
            q.where('refcliente', isEqualTo: widget.ref).where('categoria', isEqualTo: 'GASEOSA').where('cantidad', isNotEqualTo: 0),
      ),
      builder: (_, snap) {
        final bodegas = snap.data ?? [];
        return GestureDetector(
          onTap: hasItems ? () async => _crearPedido(bodegas) : null,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 48,
            decoration: BoxDecoration(
              color: hasItems ? _C.blue : _C.tm.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
              boxShadow: hasItems ? [BoxShadow(color: _C.blue.withOpacity(0.3), blurRadius: 16, offset: const Offset(0, 4))] : null,
            ),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(Icons.add_circle_outline_rounded, color: hasItems ? Colors.white : _C.tm, size: 20),
              const SizedBox(width: 8),
              Text('Crear Pedido', style: _syne(14, FontWeight.w700, hasItems ? Colors.white : _C.tm)),
            ]),
          ),
        );
      },
    );
  }

  // ── crear pedido ───────────────────────────────────────
  Future<void> _crearPedido(List<BodegaRecord> bodegas) async {
    setState(() {
      _overlayTitle = 'Creando Pedido';
      _overlaySubtitle = 'Guardando productos\ny enviando notificación…';
      _overlayVisible = true;
    });
    try {
      FFAppState().CODIGORAMDON = valueOrDefault<int>(functions.codigoramdon(), 2222);
      setState(() {});

      final ref = PedidoRecord.collection.doc();
      await ref.set({
        ...createPedidoRecordData(
          crerador: widget.ref,
          monto: functions.sumarPedido(_items),
          fechaa: functions.fechaa(getCurrentTimestamp.toString()),
          categoria: 'GASEOSA',
          estado: false,
          codigo: valueOrDefault<int>(FFAppState().CODIGORAMDON, 2222),
        ),
        ...mapToFirestore({'productoselec': _items.map((e) => e.reference).toList()}),
      });

      final pedidocreado = PedidoRecord.getDocumentFromData({
        ...createPedidoRecordData(
          crerador: widget.ref,
          monto: functions.sumarPedido(_items),
          fechaa: functions.fechaa(getCurrentTimestamp.toString()),
          categoria: 'GASEOSA',
          estado: false,
          codigo: valueOrDefault<int>(FFAppState().CODIGORAMDON, 2222),
        ),
        ...mapToFirestore({'productoselec': _items.map((e) => e.reference).toList()}),
      }, ref);

      await actions.crearOActualizarEnvasesDesdePedido(pedidocreado.reference, widget.numero!);
      await actions.enviarNotificacionPedido(
        widget.idonesignal!,
        'Hola, ${widget.nombre} — tu pedido fue generado correctamente.',
        valueOrDefault<String>(FFAppState().CODIGORAMDON.toString(), '2222'),
      );

      if (_bodegaState == false) {
        await actions.eliminarDocumentosBodega(
          bodegas.map((e) => e.reference).toList(),
          'GASEOSA',
        );
        setState(() => _bodegaState = null);
      }

      setState(() {
        _items.clear();
        _overlayVisible = false;
      });

      if (!mounted) return;
      await showDialog(
        context: context,
        builder: (ctx) => Dialog(
          elevation: 0,
          insetPadding: EdgeInsets.zero,
          backgroundColor: Colors.transparent,
          alignment: AlignmentDirectional(0, 0).resolve(Directionality.of(context)),
          child: AbonoWidget(
            precio: (pedidocreado.monto ?? 0).toDouble(),
            refpedido: pedidocreado.reference,
            nombre: widget.nombre!,
            numero: widget.numero!,
          ),
        ),
      );

      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => _overlayVisible = false);
      _toast('Error al crear el pedido — $e');
    }
  }

  Widget _infoChip(IconData icon, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: color, size: 13),
        const SizedBox(width: 5),
        Text(value, style: _dm(12, FontWeight.w600, color)),
      ]),
    );
  }
}
