// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'gaseosaanadir_model.dart';
export 'gaseosaanadir_model.dart';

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

class GaseosaanadirWidget extends StatefulWidget {
  const GaseosaanadirWidget({
    super.key,
    this.producto,
    this.pedidoref,
    required this.nombrecliente,
    required this.whasap,
    required this.refcliente,
  });

  final DocumentReference? producto;
  final DocumentReference? pedidoref;
  final String? nombrecliente;
  final int? whasap;
  final DocumentReference? refcliente;

  @override
  State<GaseosaanadirWidget> createState() => _GaseosaanadirWidgetState();
}

class _GaseosaanadirWidgetState extends State<GaseosaanadirWidget> {
  late GaseosaanadirModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GaseosaanadirModel());
    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  TextStyle _syne(double size, FontWeight w, Color c) => GoogleFonts.syne(fontSize: size, fontWeight: w, color: c, letterSpacing: -0.3);

  TextStyle _dm(double size, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: size, fontWeight: w, color: c);

  void _toast(String msg, {Color accent = _C.green}) {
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

  Future<bool> _confirmDialog({
    required int cantBodega,
    required int cantFacturar,
  }) async {
    return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: _C.surface2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: _C.border2),
            ),
            title: Text('Confirmar distribución', style: _syne(16, FontWeight.w700, _C.tp)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _confirmRow(
                  icon: Icons.warehouse_rounded,
                  label: 'Van a Bodega',
                  value: '$cantBodega und',
                  color: _C.amber,
                ),
                const SizedBox(height: 10),
                _confirmRow(
                  icon: Icons.receipt_long_rounded,
                  label: 'Se facturan',
                  value: '$cantFacturar und',
                  color: _C.green,
                ),
              ],
            ),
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

  Widget _confirmRow({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Row(children: [
      Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color, size: 16),
      ),
      const SizedBox(width: 12),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: _dm(11, FontWeight.w500, _C.ts)),
        Text(value, style: _syne(15, FontWeight.w700, color)),
      ]),
    ]);
  }

  Widget _statChip({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
    required Color dim,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _C.surface2,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _C.border),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(
            label.toUpperCase(),
            style: _dm(9, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.9),
          ),
          Icon(icon, color: color.withOpacity(0.4), size: 16),
        ]),
        const SizedBox(height: 6),
        Text(value, style: _syne(16, FontWeight.w800, color)),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<ProductoClientesRecord>(
      stream: ProductoClientesRecord.getDocument(widget.producto!),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: _C.surface,
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.all(40),
            child: Center(child: SpinKitRotatingPlain(color: _C.amber, size: 36)),
          );
        }

        final containerProductoClientesRecord = snapshot.data!;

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
              // ── handle ─────────────────────────────────
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: _C.tm,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),

              // ── header ─────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: _C.amberDim,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.warehouse_rounded, color: _C.amber, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Enviar a Bodega', style: _syne(16, FontWeight.w700, _C.tp)),
                    Text(
                      widget.nombrecliente ?? '',
                      style: _dm(12, FontWeight.w400, _C.ts),
                    ),
                  ]),
                ]),
              ),
              const SizedBox(height: 20),
              Divider(height: 1, color: _C.border2),
              const SizedBox(height: 20),

              // ── stats ───────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(children: [
                  Expanded(
                    child: _statChip(
                      label: 'En Pedido',
                      value: '${containerProductoClientesRecord.cantidad} und',
                      icon: Icons.shopping_bag_rounded,
                      color: _C.blue,
                      dim: _C.blueDim,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _statChip(
                      label: 'Precio Unit.',
                      value: formatNumber(
                        containerProductoClientesRecord.cantidad > 0
                            ? containerProductoClientesRecord.precio / containerProductoClientesRecord.cantidad
                            : 0,
                        formatType: FormatType.decimal,
                        decimalType: DecimalType.periodDecimal,
                      ),
                      icon: Icons.attach_money_rounded,
                      color: _C.green,
                      dim: _C.greenDim,
                    ),
                  ),
                ]),
              ),
              const SizedBox(height: 20),

              // ── input ───────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '¿Cuántas van a Bodega?',
                      style: _dm(13, FontWeight.w500, _C.ts),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _model.textController,
                      focusNode: _model.textFieldFocusNode,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      style: _dm(15, FontWeight.w500, _C.tp),
                      decoration: InputDecoration(
                        hintText: 'Escribe la cantidad aquí',
                        hintStyle: _dm(14, FontWeight.w400, _C.tm),
                        isDense: true,
                        filled: true,
                        fillColor: _C.surface2,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                        prefixIcon: const Icon(
                          Icons.warehouse_rounded,
                          color: _C.amber,
                          size: 20,
                        ),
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
                      validator: _model.textControllerValidator.asValidator(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ── botón registrar ─────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: StreamBuilder<List<BodegaRecord>>(
                  stream: queryBodegaRecord(
                    queryBuilder: (bodegaRecord) => bodegaRecord.where('refcliente', isEqualTo: widget.refcliente),
                    singleRecord: true,
                  ),
                  builder: (context, snap) {
                    if (!snap.hasData) {
                      return Center(
                        child: SpinKitRotatingPlain(color: _C.amber, size: 28),
                      );
                    }
                    final buttonBodegaRecord = snap.data!.isNotEmpty ? snap.data!.first : null;

                    return GestureDetector(
                      onTap: () async {
                        // 1) Validar input
                        final texto = _model.textController.text.trim();
                        if (texto.isEmpty) {
                          _toast('Ingresa la cantidad que va a bodega', accent: _C.red);
                          return;
                        }
                        final cantBodega = int.tryParse(texto);
                        if (cantBodega == null || cantBodega < 1) {
                          _toast('Debe ir al menos 1 unidad a bodega', accent: _C.red);
                          return;
                        }
                        if (cantBodega > containerProductoClientesRecord.cantidad) {
                          _toast(
                            'Maximo ${containerProductoClientesRecord.cantidad} und disponibles',
                            accent: _C.red,
                          );
                          return;
                        }

                        // 2) Calcular distribucion
                        final precioPorUnidad = containerProductoClientesRecord.cantidad > 0
                            ? containerProductoClientesRecord.precio ~/ containerProductoClientesRecord.cantidad
                            : 0;
                        final precioEnBodega = precioPorUnidad * cantBodega;
                        final cantFacturar = containerProductoClientesRecord.cantidad - cantBodega;

                        // 3) Confirmar
                        final ok = await _confirmDialog(
                          cantBodega: cantBodega,
                          cantFacturar: cantFacturar,
                        );
                        if (!ok) return;

                        // 4) Actualizar ProductoClientes
                        await containerProductoClientesRecord.reference.update({
                          ...createProductoClientesRecordData(
                            precio: precioPorUnidad * cantFacturar,
                          ),
                          ...mapToFirestore({
                            'cantidad': FieldValue.increment(-cantBodega),
                          }),
                        });

                        // 5) Descontar del Pedido
                        await widget.pedidoref!.update({
                          ...mapToFirestore({
                            'monto': FieldValue.increment(-precioEnBodega),
                            'Deuda': FieldValue.increment(-precioEnBodega),
                          }),
                        });

                        // 6) Upsert en Bodega
                        // ✅ FIX: widget.refcliente!.id en lugar de
                        //         containerProductoClientesRecord.ref!.id
                        _model.resultadoBodega = await actions.upsertBodega(
                          buttonBodegaRecord?.reference,
                          valueOrDefault<String>(
                            containerProductoClientesRecord.nombre,
                            'mm',
                          ),
                          widget.pedidoref!.id,
                          widget.refcliente!.id, // ← CORREGIDO
                          widget.nombrecliente!,
                          cantBodega,
                          precioEnBodega,
                        );

                        // 7) Feedback y cerrar
                        if (!mounted) return;
                        if (_model.resultadoBodega == 'actualizado') {
                          _toast('Bodega actualizada correctamente');
                          context.safePop();
                        } else if (_model.resultadoBodega == 'creado') {
                          _toast('Producto registrado en bodega');
                          context.safePop();
                        } else {
                          _toast('Error al registrar en bodega', accent: _C.red);
                          context.safePop();
                        }

                        safeSetState(() {});
                      },
                      child: Container(
                        width: double.infinity,
                        height: 50,
                        decoration: BoxDecoration(
                          color: _C.amber,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: _C.amber.withOpacity(0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Registrar y enviar a Bodega',
                          style: _dm(14, FontWeight.w700, Colors.black),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        );
      },
    );
  }
}
