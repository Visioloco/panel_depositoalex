import '/backend/backend.dart';
import '/components/abono/abono_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'crear_pedidoo_model.dart';
export 'crear_pedidoo_model.dart';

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

class CrearPedidooWidget extends StatefulWidget {
  const CrearPedidooWidget({
    super.key,
    required this.ref,
    required this.nombre,
    required this.numero,
    required this.bodega,
    required this.idonesigna,
  });

  final DocumentReference? ref;
  final String? nombre;
  final int? numero;
  final List<DocumentReference>? bodega;
  final String? idonesigna;

  @override
  State<CrearPedidooWidget> createState() => _CrearPedidooWidgetState();
}

class _CrearPedidooWidgetState extends State<CrearPedidooWidget> with SingleTickerProviderStateMixin {
  late CrearPedidooModel _model;

  bool? _bodegaState;
  bool _overlayVisible = false;
  String _overlayTitle = '';
  String _overlaySubtitle = '';

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CrearPedidooModel());
    _model.unoTextController ??= TextEditingController();
    _model.unoFocusNode ??= FocusNode();
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  TextStyle _syne(double size, FontWeight w, Color c) => GoogleFonts.syne(fontSize: size, fontWeight: w, color: c, letterSpacing: -0.3);

  TextStyle _dm(double size, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: size, fontWeight: w, color: c);

  Widget _spinner() => Center(
        child: SizedBox(
          width: 40,
          height: 40,
          child: SpinKitRotatingPlain(color: _C.amber, size: 40),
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

  Widget _primaryBtn(String label, {bool enabled = true, required VoidCallback? onTap}) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 48,
        decoration: BoxDecoration(
          color: enabled ? _C.amber : _C.tm.withOpacity(0.15),
          borderRadius: BorderRadius.circular(10),
          boxShadow: enabled ? [BoxShadow(color: _C.amber.withOpacity(0.3), blurRadius: 16, offset: const Offset(0, 4))] : null,
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.add_circle_outline_rounded, color: enabled ? Colors.black : _C.tm, size: 20),
          const SizedBox(width: 8),
          Text(label, style: _syne(14, FontWeight.w700, enabled ? Colors.black : _C.tm)),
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
                child: Text('Sí', style: _dm(13, FontWeight.w600, _C.amber)),
              ),
            ],
          ),
        ) ??
        false;
  }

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
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: _C.amber.withOpacity(0.15), width: 1.5),
                    ),
                    child: Center(
                      child: Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _C.amberDim,
                          border: Border.all(color: _C.amber.withOpacity(0.3), width: 1),
                        ),
                        child: Center(child: SpinKitRotatingPlain(color: _C.amber, size: 32)),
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
                        color: _C.amber,
                        minHeight: 3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ✅ FIX: filtra solo refs con categoria == 'ALCOHOL' antes de convertir
  Future<void> _traerBodega() async {
    if (_bodegaState != null) return;

    safeSetState(() {
      _bodegaState = true;
      _overlayTitle = 'Trayendo Bodega';
      _overlaySubtitle = 'Convirtiendo productos\npara el pedido…';
      _overlayVisible = true;
    });

    try {
      // Leer cada doc de bodega y conservar solo los de categoría ALCOHOL
      final bodegasFiltradas = <DocumentReference>[];
      for (final ref in widget.bodega!) {
        final doc = await BodegaRecord.getDocumentOnce(ref);
        if (doc.categoria == 'ALCOHOL') {
          bodegasFiltradas.add(ref);
        }
      }

      if (bodegasFiltradas.isEmpty) {
        throw Exception('No hay productos de ALCOHOL en bodega');
      }

      final result = await actions.convertirBodegaAProductoCliente(
        bodegasFiltradas,
        widget.ref!,
      );

      if (result == null || result.isEmpty) {
        throw Exception('La bodega está vacía o no devolvió productos');
      }

      _model.listpro = result;
      _model.productSelected = result.toList().cast<ProductoClientesRecord>();

      if (!mounted) return;
      safeSetState(() {
        _bodegaState = false;
        _overlayVisible = false;
      });
    } catch (e) {
      if (!mounted) return;
      safeSetState(() {
        _bodegaState = null;
        _overlayVisible = false;
      });
      _toast('Error al traer bodega — $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Form(
      key: _model.formKey,
      autovalidateMode: AutovalidateMode.disabled,
      child: Stack(
        children: [
          Container(
            color: _C.bg,
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildCategorias(),
                        const SizedBox(height: 20),
                        if (_model.choiceChipsValue != null && _model.choiceChipsValue != '') _buildProductSelector(),
                        const SizedBox(height: 20),
                        _buildProductTable(),
                        const SizedBox(height: 20),
                        _buildCreateButton(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          _buildLoadingOverlay(),
        ],
      ),
    );
  }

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
          Text('Alcohol · ${widget.nombre ?? ''}', style: _dm(12, FontWeight.w400, _C.tm)),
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
                        color: _C.amber.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: _C.amber.withOpacity(0.25)),
                      ),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        SizedBox(
                          width: 13,
                          height: 13,
                          child: CircularProgressIndicator(strokeWidth: 2, color: _C.amber),
                        ),
                        const SizedBox(width: 8),
                        Text('Trayendo…', style: _dm(12, FontWeight.w600, _C.amber)),
                      ]),
                    )
                  : _ghostBtn(
                      'Traer Bodega',
                      Icons.inventory_2_rounded,
                      _C.amber,
                      _traerBodega,
                      key: const ValueKey('idle'),
                    ),
        ),
      ]),
    );
  }

  Widget _buildCategorias() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('CATEGORÍA', style: _dm(10, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.8)),
      const SizedBox(height: 10),
      StreamBuilder<List<CategoriaRecord>>(
        stream: queryCategoriaRecord(
          queryBuilder: (q) => q.where('nombre', isNotEqualTo: 'GASEOSA').orderBy('nombre', descending: true),
        ),
        builder: (_, snap) {
          if (!snap.hasData) return _spinner();
          final cats = snap.data!;
          return Wrap(
            spacing: 8,
            runSpacing: 8,
            children: cats.map((cat) {
              final selected = _model.choiceChipsValue == cat.nombre;
              return GestureDetector(
                onTap: () {
                  safeSetState(() {
                    _model.choiceChipsValue = cat.nombre;
                    _model.droppValue = null;
                    _model.droppValueController?.reset();
                    _model.tmpProductSelected = null;
                    _model.unoTextController?.clear();
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: selected ? _C.amber : _C.surface2,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: selected ? _C.amber : _C.border2),
                    boxShadow: selected ? [BoxShadow(color: _C.amber.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 3))] : null,
                  ),
                  child: Text(
                    cat.nombre,
                    style: _dm(13, FontWeight.w600, selected ? Colors.black : _C.ts),
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    ]);
  }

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
          Container(width: 6, height: 6, decoration: const BoxDecoration(color: _C.amber, shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Text(_model.choiceChipsValue ?? '', style: _syne(15, FontWeight.w700, _C.amber)),
        ]),
        const SizedBox(height: 4),
        Text('Selecciona el producto y la cantidad a agregar', style: _dm(11, FontWeight.w400, _C.tm)),
        const SizedBox(height: 16),
        StreamBuilder<List<ProductosRecord>>(
          key: ValueKey(_model.choiceChipsValue),
          stream: queryProductosRecord(
            queryBuilder: (q) => q.where('categoria', isEqualTo: _model.choiceChipsValue).orderBy('nombre', descending: true),
          ),
          builder: (_, snap) {
            if (!snap.hasData) {
              return const SizedBox(
                height: 44,
                child: Center(
                  child: LinearProgressIndicator(color: _C.amber, backgroundColor: _C.surface2),
                ),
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
              Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                Expanded(
                  child: Container(
                    height: 44,
                    decoration: BoxDecoration(
                      color: _C.surface2,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: _C.border2),
                    ),
                    child: DropdownButtonFormField<String>(
                      value: _model.droppValue,
                      isExpanded: true,
                      dropdownColor: _C.surface2,
                      menuMaxHeight: 320,
                      icon: const Icon(Icons.keyboard_arrow_down_rounded, color: _C.ts, size: 20),
                      hint: Text('Seleccionar producto…', style: _dm(13, FontWeight.w400, _C.tm)),
                      style: _dm(13, FontWeight.w500, _C.tp),
                      decoration: const InputDecoration(
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        filled: true,
                        fillColor: Colors.transparent,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        border: InputBorder.none,
                      ),
                      items: prods.map((prod) {
                        return DropdownMenuItem<String>(
                          value: prod.reference.id,
                          child: Text(prod.nombre, style: _dm(13, FontWeight.w500, _C.tp), overflow: TextOverflow.ellipsis),
                        );
                      }).toList(),
                      onChanged: (val) async {
                        if (val == null) return;
                        safeSetState(() {
                          _model.droppValue = val;
                          _model.tmpProductSelected = null;
                        });
                        final doc = await ProductosRecord.getDocumentOnce(functions.returnDocReference(val));
                        safeSetState(() {
                          _model.mmakl = doc;
                          _model.tmpProductSelected = doc;
                        });
                      },
                    ),
                  ),
                ),
                if (_model.tmpProductSelected != null) ...[
                  const SizedBox(width: 12),
                  _infoChip(Icons.inventory_2_outlined, '${_model.tmpProductSelected!.cantidad} uds', _C.blue),
                  const SizedBox(width: 8),
                  _infoChip(
                    Icons.attach_money_rounded,
                    formatNumber(_model.tmpProductSelected!.preciocliente,
                        formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
                    _C.green,
                  ),
                ],
              ]),
              if (_model.droppValue != null && _model.droppValue!.isNotEmpty && _model.tmpProductSelected != null) ...[
                const SizedBox(height: 14),
                Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                  SizedBox(
                    width: 140,
                    height: 44,
                    child: TextFormField(
                      controller: _model.unoTextController,
                      focusNode: _model.unoFocusNode,
                      keyboardType: TextInputType.number,
                      style: _dm(13, FontWeight.w500, _C.tp),
                      cursorColor: _C.amber,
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
                            OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _C.amber)),
                        errorBorder:
                            OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _C.red)),
                        focusedErrorBorder:
                            OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _C.red)),
                      ),
                      validator: _model.unoTextControllerValidator.asValidator(context),
                    ),
                  ),
                  const SizedBox(width: 10),
                  _ghostBtn('Añadir a la lista', Icons.add_rounded, _C.amber, _addProduct),
                ]),
              ],
            ]);
          },
        ),
      ]),
    );
  }

  void _addProduct() async {
    if (_model.tmpProductSelected == null) {
      _toast('Selecciona un producto primero');
      return;
    }
    if (_model.tmpProductSelected!.cantidad <= 0) {
      _toast('Sin stock disponible en inventario');
      return;
    }
    if (_model.unoTextController == null || _model.unoTextController!.text.trim().isEmpty) {
      _toast('Ingresa una cantidad');
      return;
    }

    final qty = int.tryParse(_model.unoTextController!.text.trim());
    if (qty == null || qty <= 0) {
      _toast('Cantidad inválida');
      return;
    }
    if (qty > _model.tmpProductSelected!.cantidad) {
      _toast('Stock insuficiente — disponible: ${_model.tmpProductSelected!.cantidad}');
      return;
    }
    if (_model.formKey.currentState == null || !_model.formKey.currentState!.validate()) return;

    final docRef = ProductoClientesRecord.collection.doc();
    final data = createProductoClientesRecordData(
      nombre: _model.tmpProductSelected!.nombre,
      cantidad: qty,
      precio: _model.tmpProductSelected!.preciocliente * qty,
      ref: widget.ref,
      fecha: getCurrentTimestamp,
      ideproduct: _model.tmpProductSelected!.reference,
      envase: _model.tmpProductSelected!.envase,
    );
    await docRef.set(data);
    _model.newProducts = ProductoClientesRecord.getDocumentFromData(data, docRef);
    await _model.tmpProductSelected!.reference.update({
      ...mapToFirestore({'cantidad': FieldValue.increment(-qty)}),
    });
    _model.addToProductSelected(_model.newProducts!);
    safeSetState(() {
      _model.droppValue = null;
      _model.droppValueController = null;
      _model.tmpProductSelected = null;
      _model.unoTextController?.clear();
    });
    _toast('Producto añadido ✓');
  }

  Widget _buildProductTable() {
    final items = _model.productSelected;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Text('Productos seleccionados', style: _syne(15, FontWeight.w700, _C.tp)),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: _C.amberDim,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _C.amber.withOpacity(0.25)),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Text('Total  ', style: _dm(11, FontWeight.w500, _C.ts)),
            Text(
              formatNumber(functions.sumarPedido(items.toList()), formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
              style: _syne(13, FontWeight.w800, _C.amber),
            ),
          ]),
        ),
      ]),
      const SizedBox(height: 10),
      if (items.isEmpty)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 32),
          decoration: BoxDecoration(color: _C.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: _C.border)),
          child: Column(children: [
            const Icon(Icons.shopping_cart_outlined, color: _C.tm, size: 32),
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
          ...items.asMap().entries.map((entry) => _tableRow(entry.value, entry.key == items.length - 1)),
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
                decoration: const BoxDecoration(color: _C.amber, shape: BoxShape.circle)),
            Expanded(child: Text(item.nombre, style: _dm(13, FontWeight.w500, _C.tp), overflow: TextOverflow.ellipsis)),
          ]),
        ),
        Expanded(flex: 2, child: Text('${item.cantidad} uds', style: _dm(13, FontWeight.w400, _C.ts))),
        Expanded(
          flex: 2,
          child: Text(formatNumber(item.precio, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
              style: _dm(13, FontWeight.w500, _C.tp)),
        ),
        GestureDetector(
          onTap: () async {
            final ok = await _confirmDialog('Eliminar Producto', '¿Desea eliminar este producto?');
            if (ok) {
              if (item.ideproduct != null) {
                await item.ideproduct!.update({
                  ...mapToFirestore({'cantidad': FieldValue.increment(item.cantidad)}),
                });
              }
              await item.reference.delete();
              _model.removeFromProductSelected(item);
              safeSetState(() {});
            }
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

  Widget _buildCreateButton() {
    final hasItems = _model.productSelected.isNotEmpty;
    return StreamBuilder<List<BodegaRecord>>(
      stream: queryBodegaRecord(
        queryBuilder: (q) =>
            q.where('refcliente', isEqualTo: widget.ref).where('categoria', isEqualTo: 'ALCOHOL').where('cantidad', isNotEqualTo: 0),
      ),
      builder: (_, snap) {
        final bodegas = snap.data ?? [];
        return _primaryBtn('Crear Pedido', enabled: hasItems, onTap: () async => _crearPedido(bodegas));
      },
    );
  }

  Future<void> _crearPedido(List<BodegaRecord> bodegas) async {
    safeSetState(() {
      _overlayTitle = 'Creando Pedido';
      _overlaySubtitle = 'Guardando productos\ny enviando notificación…';
      _overlayVisible = true;
    });

    try {
      FFAppState().CODIGORAMDON = valueOrDefault<int>(functions.codigoramdon(), 1111);
      safeSetState(() {});

      final ref = PedidoRecord.collection.doc();
      await ref.set({
        ...createPedidoRecordData(
          crerador: widget.ref,
          monto: functions.sumarPedido(_model.productSelected.toList()),
          fechaa: functions.fechaa(getCurrentTimestamp.toString()),
          categoria: 'ALCOHOL',
          estado: false,
          codigo: valueOrDefault<int>(FFAppState().CODIGORAMDON, 1111),
        ),
        ...mapToFirestore({'productoselec': _model.productSelected.map((e) => e.reference).toList()}),
      });

      _model.pedidocreado = PedidoRecord.getDocumentFromData({
        ...createPedidoRecordData(
          crerador: widget.ref,
          monto: functions.sumarPedido(_model.productSelected.toList()),
          fechaa: functions.fechaa(getCurrentTimestamp.toString()),
          categoria: 'ALCOHOL',
          estado: false,
          codigo: valueOrDefault<int>(FFAppState().CODIGORAMDON, 1111),
        ),
        ...mapToFirestore({'productoselec': _model.productSelected.map((e) => e.reference).toList()}),
      }, ref);

      await actions.crearOActualizarEnvasesDesdePedido(_model.pedidocreado!.reference, widget.numero!);
      await actions.enviarNotificacionPedido(
        widget.idonesigna!,
        'Hola, ${widget.nombre} — tu pedido fue generado correctamente.',
        valueOrDefault<String>(FFAppState().CODIGORAMDON.toString(), '1111'),
      );

      _model.productSelected = [];
      _model.tmpProductSelected = null;
      safeSetState(() {});

      if (_bodegaState == false) {
        await actions.eliminarDocumentosBodega(
          bodegas.map((e) => e.reference).toList(),
          'ALCOHOL',
        );
        safeSetState(() => _bodegaState = null);
      }

      if (!mounted) return;
      safeSetState(() => _overlayVisible = false);

      await showDialog(
        context: context,
        builder: (ctx) => Dialog(
          elevation: 0,
          insetPadding: EdgeInsets.zero,
          backgroundColor: Colors.transparent,
          alignment: AlignmentDirectional(0, 0).resolve(Directionality.of(context)),
          child: AbonoWidget(
            precio: (_model.pedidocreado!.monto ?? 0).toDouble(),
            refpedido: _model.pedidocreado?.reference,
            nombre: widget.nombre!,
            numero: widget.numero!,
          ),
        ),
      );

      if (mounted) Navigator.pop(context);
      safeSetState(() {});
    } catch (e) {
      if (!mounted) return;
      safeSetState(() => _overlayVisible = false);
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
