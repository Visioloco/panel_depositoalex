import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'crear_producto_model.dart';
export 'crear_producto_model.dart';

// ══════════════════════════════════════
// PALETA UNIFICADA — misma que productos_widget y crear_pedido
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
  static const tp = Color(0xFFF1F0F5);
  static const ts = Color(0xFF8B8A9B);
  static const tm = Color(0xFF555468);
}

class CrearProductoWidget extends StatefulWidget {
  const CrearProductoWidget({super.key});

  @override
  State<CrearProductoWidget> createState() => _CrearProductoWidgetState();
}

class _CrearProductoWidgetState extends State<CrearProductoWidget> {
  late CrearProductoModel _model;

  // Categoría seleccionada del dropdown
  String? _categoriaSel;
  // Envase seleccionado
  String? _envaseSel;
  // Si está guardando
  bool _saving = false;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CrearProductoModel());

    _model.nameTextController ??= TextEditingController();
    _model.nameFocusNode ??= FocusNode();
    _model.textController2 ??= TextEditingController(); // nueva categoría
    _model.textFieldFocusNode ??= FocusNode();
    _model.precioTextController ??= TextEditingController();
    _model.precioFocusNode ??= FocusNode();
    _model.precioclientesTextController ??= TextEditingController();
    _model.precioclientesFocusNode ??= FocusNode();
    _model.cantidadTextController ??= TextEditingController();
    _model.cantidadFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  // ── Helpers tipográficos ──────────────────────────────────
  TextStyle _syne(double size, FontWeight w, Color c) => GoogleFonts.syne(fontSize: size, fontWeight: w, color: c, letterSpacing: -0.3);

  TextStyle _dm(double size, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: size, fontWeight: w, color: c);

  // ── Input decorator unificado ─────────────────────────────
  InputDecoration _inputDec({
    String? hint,
    Widget? suffix,
    Widget? prefix,
  }) =>
      InputDecoration(
        isDense: true,
        hintText: hint,
        hintStyle: _dm(13, FontWeight.w400, _C.tm),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        filled: true,
        fillColor: _C.surface2,
        suffixIcon: suffix,
        prefixIcon: prefix,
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

  // ── Label de campo ────────────────────────────────────────
  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(
          text,
          style: _dm(11, FontWeight.w600, _C.ts).copyWith(letterSpacing: 0.6),
        ),
      );

  // ── Campo de texto genérico ───────────────────────────────
  Widget _field({
    required TextEditingController? controller, // nullable — igual que el modelo
    required FocusNode? focusNode, // nullable — igual que el modelo
    required String label,
    String? hint,
    TextInputType keyboardType = TextInputType.text,
    TextInputAction action = TextInputAction.next,
    TextCapitalization cap = TextCapitalization.none,
    Widget? suffix,
    FormFieldValidator<String>? validator,
    List<TextInputFormatter>? formatters,
  }) =>
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label(label),
          TextFormField(
            controller: controller,
            focusNode: focusNode,
            autofocus: false,
            obscureText: false,
            textInputAction: action,
            textCapitalization: cap,
            keyboardType: keyboardType,
            style: _dm(14, FontWeight.w400, _C.tp),
            cursorColor: _C.amber,
            decoration: _inputDec(hint: hint, suffix: suffix),
            validator: validator,
            inputFormatters: formatters,
          ),
        ],
      );

  // ── Dropdown personalizado ────────────────────────────────
  Widget _dropdown<T>({
    required String label,
    required String hint,
    required List<String> options,
    required String? value,
    required void Function(String?) onChanged,
  }) =>
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label(label),
          Container(
            height: 44,
            decoration: BoxDecoration(
              color: _C.surface2,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: _C.border2),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: value,
                hint: Text(hint, style: _dm(13, FontWeight.w400, _C.tm)),
                dropdownColor: _C.surface2,
                style: _dm(14, FontWeight.w400, _C.tp),
                icon: Icon(Icons.keyboard_arrow_down_rounded, color: _C.ts, size: 20),
                isExpanded: true,
                items: options
                    .map((o) => DropdownMenuItem(
                          value: o,
                          child: Text(o, style: _dm(14, FontWeight.w400, _C.tp)),
                        ))
                    .toList(),
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      );

  // ── Botón principal ───────────────────────────────────────
  Widget _submitBtn() => GestureDetector(
        onTap: _saving ? null : _onGuardar,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          height: 50,
          decoration: BoxDecoration(
            color: _saving ? _C.amber.withOpacity(0.5) : _C.amber,
            borderRadius: BorderRadius.circular(12),
            boxShadow: _saving ? null : [BoxShadow(color: _C.amber.withOpacity(0.35), blurRadius: 16, offset: const Offset(0, 4))],
          ),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            if (_saving)
              SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black),
              )
            else
              const Icon(Icons.add_circle_outline_rounded, color: Colors.black, size: 18),
            const SizedBox(width: 10),
            Text(
              _saving ? 'Guardando…' : 'Agregar Producto',
              style: _syne(14, FontWeight.w700, Colors.black),
            ),
          ]),
        ),
      );

  // ── Lógica de guardado ────────────────────────────────────
  Future<void> _onGuardar() async {
    final ok = await _confirmDialog('Crear Producto', '¿Desea guardar el nuevo producto?');
    if (!ok) return;

    setState(() => _saving = true);

    try {
      // Crear categoría nueva si se ingresó
      final nuevaCat = _model.textController2.text.trim();
      if (nuevaCat.isNotEmpty) {
        await CategoriaRecord.collection.doc().set(createCategoriaRecordData(nombre: nuevaCat));
      }

      // Determinar categoría final
      final categoriaFinal = nuevaCat.isNotEmpty ? nuevaCat : _categoriaSel;

      await ProductosRecord.collection.doc().set(createProductosRecordData(
            nombre: _model.nameTextController.text.trim(),
            cantidad: int.tryParse(_model.cantidadTextController.text.trim()),
            precio: int.tryParse(_model.precioTextController.text.trim()),
            preciocliente: int.tryParse(_model.precioclientesTextController.text.trim()),
            fechaa: functions.fechaa(getCurrentTimestamp.toString()),
            historial: 1.0,
            descripcion: 'Producto Creado',
            categoria: categoriaFinal,
            envase: _envaseSel,
          ));

      Navigator.pop(context);

      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Producto creado correctamente ✓', style: _dm(13, FontWeight.w500, _C.tp)),
        backgroundColor: _C.surface3,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: _C.amber.withOpacity(0.4)),
        ),
        margin: const EdgeInsets.all(20),
        duration: const Duration(milliseconds: 3500),
      ));
    } catch (e) {
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Error al guardar: $e', style: _dm(13, FontWeight.w500, _C.tp)),
        backgroundColor: _C.redDim,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: _C.red.withOpacity(0.4)),
        ),
        margin: const EdgeInsets.all(20),
      ));
    }
  }

  // ── Diálogo de confirmación ───────────────────────────────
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

  // ════════════════════════════════════════════════════════
  // BUILD
  // ════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        border: const Border(top: BorderSide(color: _C.border2)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Handle ─────────────────────────────────────
          Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 4),
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(color: _C.tm, borderRadius: BorderRadius.circular(2)),
            ),
          ),

          // ── Header ─────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Row(children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: _C.amberDim,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: _C.amber.withOpacity(0.25)),
                ),
                child: const Center(child: Icon(Icons.inventory_2_rounded, color: _C.amber, size: 18)),
              ),
              const SizedBox(width: 14),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Nuevo Producto', style: _syne(18, FontWeight.w800, _C.tp)),
                Text('Completa todos los campos', style: _dm(12, FontWeight.w400, _C.tm)),
              ]),
              const Spacer(),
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
                  child: const Center(child: Icon(Icons.close_rounded, color: _C.ts, size: 16)),
                ),
              ),
            ]),
          ),

          // ── Divider ────────────────────────────────────
          Container(height: 1, color: _C.border),

          // ── Formulario ─────────────────────────────────
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nombre
                  _field(
                    controller: _model.nameTextController,
                    focusNode: _model.nameFocusNode,
                    label: 'NOMBRE DEL PRODUCTO',
                    hint: 'Ej. Ron Medellín 750ml',
                    cap: TextCapitalization.words,
                    suffix: const Icon(Icons.label_outline_rounded, color: _C.tm, size: 18),
                    validator: _model.nameTextControllerValidator.asValidator(context),
                    formatters: [
                      if (!isAndroid && !isiOS)
                        TextInputFormatter.withFunction((old, nv) => TextEditingValue(
                              selection: nv.selection,
                              text: nv.text.toCapitalization(TextCapitalization.words),
                            )),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // Categoría: dropdown + nueva
                  _label('CATEGORÍA'),
                  Row(children: [
                    // Dropdown de categorías existentes
                    Expanded(
                      child: StreamBuilder<List<CategoriaRecord>>(
                        stream: queryCategoriaRecord(),
                        builder: (context, snap) {
                          if (!snap.hasData) {
                            return Container(
                              height: 44,
                              decoration: BoxDecoration(
                                color: _C.surface2,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: _C.border2),
                              ),
                              child: Center(
                                child: SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(strokeWidth: 2, color: _C.amber),
                                ),
                              ),
                            );
                          }
                          final cats = snap.data!.map((e) => e.nombre).toList();
                          return Container(
                            height: 44,
                            decoration: BoxDecoration(
                              color: _C.surface2,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: _C.border2),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: _categoriaSel,
                                hint: Text('Seleccionar', style: _dm(13, FontWeight.w400, _C.tm)),
                                dropdownColor: _C.surface2,
                                style: _dm(14, FontWeight.w400, _C.tp),
                                icon: Icon(Icons.keyboard_arrow_down_rounded, color: _C.ts, size: 20),
                                isExpanded: true,
                                items: cats
                                    .map((c) => DropdownMenuItem(
                                          value: c,
                                          child: Text(c, style: _dm(14, FontWeight.w400, _C.tp)),
                                        ))
                                    .toList(),
                                onChanged: (v) => setState(() => _categoriaSel = v),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Campo nueva categoría
                    Expanded(
                      child: TextFormField(
                        controller: _model.textController2,
                        focusNode: _model.textFieldFocusNode,
                        style: _dm(14, FontWeight.w400, _C.tp),
                        cursorColor: _C.amber,
                        decoration: _inputDec(
                          hint: '+ Nueva categoría',
                          suffix: const Icon(Icons.add_rounded, color: _C.tm, size: 18),
                        ),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 4),
                  Text(
                    'Selecciona una existente o escribe una nueva',
                    style: _dm(10, FontWeight.w400, _C.tm).copyWith(letterSpacing: 0.3),
                  ),
                  const SizedBox(height: 18),

                  // Envase
                  _dropdown(
                    label: 'TIENE ENVASE',
                    hint: 'Seleccionar…',
                    options: const ['SI', 'NO'],
                    value: _envaseSel,
                    onChanged: (v) => setState(() => _envaseSel = v),
                  ),
                  const SizedBox(height: 18),

                  // Precio costo + precio cliente
                  Row(children: [
                    Expanded(
                      child: _field(
                        controller: _model.precioTextController,
                        focusNode: _model.precioFocusNode,
                        label: 'PRECIO COSTO',
                        hint: '0',
                        keyboardType: TextInputType.number,
                        suffix: const Icon(Icons.attach_money_rounded, color: _C.tm, size: 18),
                        validator: _model.precioTextControllerValidator.asValidator(context),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _field(
                        controller: _model.precioclientesTextController,
                        focusNode: _model.precioclientesFocusNode,
                        label: 'PRECIO VENTA',
                        hint: '0',
                        keyboardType: TextInputType.number,
                        suffix: Icon(Icons.attach_money_rounded, color: _C.amber.withOpacity(0.7), size: 18),
                        validator: _model.precioclientesTextControllerValidator.asValidator(context),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 18),

                  // Cantidad
                  _field(
                    controller: _model.cantidadTextController,
                    focusNode: _model.cantidadFocusNode,
                    label: 'CANTIDAD INICIAL',
                    hint: '0',
                    keyboardType: TextInputType.number,
                    action: TextInputAction.done,
                    suffix: const Icon(Icons.inventory_2_outlined, color: _C.tm, size: 18),
                    validator: _model.cantidadTextControllerValidator.asValidator(context),
                  ),
                  const SizedBox(height: 28),

                  // Botón guardar
                  _submitBtn(),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
