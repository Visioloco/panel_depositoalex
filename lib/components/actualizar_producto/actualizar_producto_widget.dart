import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'actualizar_producto_model.dart';
export 'actualizar_producto_model.dart';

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
  static const tp = Color(0xFFF1F0F5);
  static const ts = Color(0xFF8B8A9B);
  static const tm = Color(0xFF555468);
}

class ActualizarProductoWidget extends StatefulWidget {
  const ActualizarProductoWidget({super.key, this.ref});
  final DocumentReference? ref;

  @override
  State<ActualizarProductoWidget> createState() => _ActualizarProductoWidgetState();
}

class _ActualizarProductoWidgetState extends State<ActualizarProductoWidget> {
  late ActualizarProductoModel _model;
  bool _saving = false;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ActualizarProductoModel());
    _model.publicoFocusNode ??= FocusNode();
    _model.precioFocusNode ??= FocusNode();
    _model.textController3 ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
    // Escuchar cambios en el campo cantidad para recalcular preview
    _model.textController3!.addListener(() => safeSetState(() {}));
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  // ── Tipografía ────────────────────────────────────────────
  TextStyle _syne(double size, FontWeight w, Color c) => GoogleFonts.syne(fontSize: size, fontWeight: w, color: c, letterSpacing: -0.3);

  TextStyle _dm(double size, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: size, fontWeight: w, color: c);

  // ── Input decorator ───────────────────────────────────────
  InputDecoration _inputDec({String? hint, Widget? suffix}) => InputDecoration(
        isDense: true,
        hintText: hint,
        hintStyle: _dm(13, FontWeight.w400, _C.tm),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        filled: true,
        fillColor: _C.surface2,
        suffixIcon: suffix,
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: _C.border2),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: _C.amber.withOpacity(0.6), width: 1.5),
          borderRadius: BorderRadius.circular(10),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: _C.red.withOpacity(0.6)),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: _C.red.withOpacity(0.6), width: 1.5),
          borderRadius: BorderRadius.circular(10),
        ),
      );

  // ── Label ─────────────────────────────────────────────────
  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(
          text,
          style: _dm(10, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.8),
        ),
      );

  // ── Info chip ─────────────────────────────────────────────
  Widget _infoChip({
    required String label,
    required String value,
    required Color accent,
    IconData? icon,
  }) =>
      Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: _C.surface2,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: accent.withOpacity(0.2)),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              if (icon != null) ...[
                Icon(icon, color: accent.withOpacity(0.4), size: 12),
                const SizedBox(width: 5),
              ],
              Text(
                label,
                style: _dm(10, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.8),
              ),
            ]),
            const SizedBox(height: 7),
            Text(
              value,
              style: _syne(15, FontWeight.w700, accent),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ]),
        ),
      );

  // ── Campo editable ────────────────────────────────────────
  Widget _editField({
    required String label,
    required TextEditingController? controller,
    required FocusNode? focusNode,
    required String hint,
    Widget? suffix,
    FormFieldValidator<String>? validator,
  }) =>
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label(label),
          TextFormField(
            controller: controller,
            focusNode: focusNode,
            autofocus: false,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            style: _dm(14, FontWeight.w500, _C.tp),
            cursorColor: _C.amber,
            decoration: _inputDec(hint: hint, suffix: suffix),
            validator: validator,
          ),
        ],
      );

  // ── Diálogo de confirmación ───────────────────────────────
  Future<bool> _confirmDialog(String title, String content) async =>
      await showDialog<bool>(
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

  // ── Toast ─────────────────────────────────────────────────
  void _toast(String msg, {bool error = false}) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: _dm(13, FontWeight.w500, _C.tp)),
      backgroundColor: error ? _C.redDim : _C.surface3,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: (error ? _C.red : _C.amber).withOpacity(0.4)),
      ),
      margin: const EdgeInsets.all(20),
      duration: const Duration(milliseconds: 3500),
    ));
  }

  // ── Lógica de guardado ────────────────────────────────────
  Future<void> _onActualizar(ProductosRecord producto) async {
    final ok = await _confirmDialog('Actualizar Producto', '¿Desea guardar los cambios?');
    if (!ok) return;

    setState(() => _saving = true);
    try {
      final nuevoPrecio = int.tryParse(_model.precioTextController?.text ?? '');
      final nuevoPrecioPublico = int.tryParse(_model.publicoTextController?.text ?? '');
      final cantidadAgregar = int.tryParse(_model.textController3?.text ?? '') ?? 0;

      await producto.reference.update({
        ...createProductosRecordData(
          precio: nuevoPrecio ?? producto.precio,
          preciocliente: nuevoPrecioPublico ?? producto.preciocliente,
          fechaa: functions.fechaa(getCurrentTimestamp.toString()),
        ),
        ...mapToFirestore({'cantidad': FieldValue.increment(cantidadAgregar)}),
      });

      FFAppState().ref = FirebaseFirestore.instance.doc('/Productos/YgFyK6lzSJ178fHZzzCN');
      FFAppState().PRECIO = 0.0;
      FFAppState().PRECIOPUBLICO = 0.0;
      safeSetState(() {});

      Navigator.pop(context);
      _toast('Producto actualizado correctamente ✓');
    } catch (e) {
      setState(() => _saving = false);
      _toast('Error al actualizar: $e', error: true);
    }
  }

  // ════════════════════════════════════════════════════════
  // BUILD
  // ════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
        border: Border(top: BorderSide(color: _C.border2)),
      ),
      child: StreamBuilder<ProductosRecord>(
        stream: ProductosRecord.getDocument(widget.ref!),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const SizedBox(
              height: 300,
              child: Center(child: SpinKitRotatingPlain(color: _C.amber, size: 40)),
            );
          }

          final producto = snapshot.data!;

          // Inicializar controladores solo la primera vez
          _model.publicoTextController ??= TextEditingController(text: producto.preciocliente.toString());
          _model.precioTextController ??= TextEditingController(text: producto.precio.toString());

          final cantidadExtra = int.tryParse(_model.textController3?.text ?? '') ?? 0;
          final nuevoStock = producto.cantidad + cantidadExtra;
          final stockOk = producto.cantidad >= 1;

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── Handle ───────────────────────────────────
              Padding(
                padding: const EdgeInsets.only(top: 14, bottom: 2),
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: _C.tm,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              // ── Header ───────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Row(children: [
                  // Ícono con borde amber
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: _C.amberDim,
                      borderRadius: BorderRadius.circular(11),
                      border: Border.all(color: _C.amber.withOpacity(0.3)),
                    ),
                    child: const Center(
                      child: Icon(Icons.edit_rounded, color: _C.amber, size: 18),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Actualizar Producto', style: _syne(17, FontWeight.w800, _C.tp)),
                    const SizedBox(height: 2),
                    Text('Modifica precios o agrega stock', style: _dm(12, FontWeight.w400, _C.tm)),
                  ]),
                  const Spacer(),
                  // Botón cerrar
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: _C.surface3,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: _C.border2),
                      ),
                      child: const Center(
                        child: Icon(Icons.close_rounded, color: _C.ts, size: 16),
                      ),
                    ),
                  ),
                ]),
              ),

              // ── Divider ──────────────────────────────────
              Container(height: 1, color: _C.border),

              // ── Cuerpo scrollable ─────────────────────────
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 22, 24, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Chips: nombre + stock ─────────────
                      Row(children: [
                        _infoChip(
                          label: 'PRODUCTO',
                          value: producto.nombre,
                          accent: _C.tp,
                          icon: Icons.inventory_2_rounded,
                        ),
                        const SizedBox(width: 12),
                        _infoChip(
                          label: 'STOCK ACTUAL',
                          value: '${producto.cantidad} und.',
                          accent: stockOk ? _C.green : _C.red,
                          icon: stockOk ? Icons.check_circle_outline_rounded : Icons.warning_amber_rounded,
                        ),
                      ]),

                      const SizedBox(height: 20),

                      // ── Precios ───────────────────────────
                      Row(children: [
                        Expanded(
                          child: _editField(
                            label: 'PRECIO COSTO',
                            controller: _model.precioTextController,
                            focusNode: _model.precioFocusNode,
                            hint: producto.precio.toString(),
                            suffix: const Icon(Icons.attach_money_rounded, color: _C.tm, size: 18),
                            validator: _model.precioTextControllerValidator?.asValidator(context),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _editField(
                            label: 'PRECIO VENTA',
                            controller: _model.publicoTextController,
                            focusNode: _model.publicoFocusNode,
                            hint: producto.preciocliente.toString(),
                            suffix: Icon(Icons.attach_money_rounded, color: _C.amber.withOpacity(0.7), size: 18),
                            validator: _model.publicoTextControllerValidator?.asValidator(context),
                          ),
                        ),
                      ]),

                      const SizedBox(height: 18),

                      // ── Cantidad a agregar ────────────────
                      _editField(
                        label: 'CANTIDAD A AGREGAR',
                        controller: _model.textController3,
                        focusNode: _model.textFieldFocusNode,
                        hint: '0  (vacío = sin cambio)',
                        suffix: const Icon(Icons.add_box_outlined, color: _C.tm, size: 18),
                        validator: _model.textController3Validator?.asValidator(context),
                      ),

                      // ── Preview nuevo stock ───────────────
                      AnimatedSize(
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOut,
                        child: cantidadExtra > 0
                            ? Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: _C.greenDim,
                                    borderRadius: BorderRadius.circular(9),
                                    border: Border.all(color: _C.green.withOpacity(0.25)),
                                  ),
                                  child: Row(children: [
                                    const Icon(Icons.trending_up_rounded, color: _C.green, size: 16),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Nuevo stock: $nuevoStock und.  (+$cantidadExtra)',
                                      style: _dm(12, FontWeight.w600, _C.green),
                                    ),
                                  ]),
                                ),
                              )
                            : const SizedBox.shrink(),
                      ),

                      const SizedBox(height: 28),

                      // ── Botón guardar ─────────────────────
                      GestureDetector(
                        onTap: _saving ? null : () => _onActualizar(producto),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: double.infinity,
                          height: 50,
                          decoration: BoxDecoration(
                            color: _saving ? _C.amber.withOpacity(0.45) : _C.amber,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow:
                                _saving ? null : [BoxShadow(color: _C.amber.withOpacity(0.30), blurRadius: 18, offset: const Offset(0, 5))],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (_saving)
                                const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(strokeWidth: 2.2, color: Colors.black),
                                )
                              else
                                const Icon(Icons.save_rounded, color: Colors.black, size: 18),
                              const SizedBox(width: 10),
                              Text(
                                _saving ? 'Guardando…' : 'Guardar Cambios',
                                style: _syne(14, FontWeight.w700, Colors.black),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 6),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
