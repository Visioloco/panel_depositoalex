import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'abono_model.dart';
export 'abono_model.dart';

class _C {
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

class AbonoWidget extends StatefulWidget {
  const AbonoWidget({
    super.key,
    this.cantidad,
    this.refpedido,
    required this.nombre,
    required this.numero,
    required this.precio,
  });

  final double? cantidad;
  final DocumentReference? refpedido;
  final String? nombre;
  final int? numero;
  final double? precio;

  @override
  State<AbonoWidget> createState() => _AbonoWidgetState();
}

class _AbonoWidgetState extends State<AbonoWidget> {
  late AbonoModel _model;

  // ── estado local para preview en tiempo real ──────────
  double _montoIngresado = 0;
  double get _total => widget.precio ?? 0;
  double get _queda => (_total - _montoIngresado).clamp(0, _total);
  double get _pct => _total > 0 ? (_montoIngresado / _total).clamp(0, 1) : 0;
  bool get _pagaTotal => _montoIngresado >= _total && _total > 0;

  @override
  void setState(VoidCallback cb) {
    super.setState(cb);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AbonoModel());
    _model.textController ??= TextEditingController(text: '0');
    _model.textFieldFocusNode ??= FocusNode();
    _model.textController!.addListener(_onMontoChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  void _onMontoChanged() {
    final v = double.tryParse(_model.textController!.text.trim()) ?? 0;
    if (v != _montoIngresado) setState(() => _montoIngresado = v);
  }

  @override
  void dispose() {
    _model.textController?.removeListener(_onMontoChanged);
    _model.maybeDispose();
    super.dispose();
  }

  TextStyle _syne(double s, FontWeight w, Color c) => GoogleFonts.syne(fontSize: s, fontWeight: w, color: c, letterSpacing: -0.3);
  TextStyle _dm(double s, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: s, fontWeight: w, color: c);

  String _fmt(double v) => formatNumber(v, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal);

  void _toast(String msg, {Color accent = _C.amber}) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(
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

  Future<bool> _confirmDialog() async {
    return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: _C.surface2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: _C.border2),
            ),
            title: Text('Confirmar pago', style: _syne(16, FontWeight.w700, _C.tp)),
            content: Text(
              _montoIngresado <= 0
                  ? '¿Continuar sin registrar pago?'
                  : _pagaTotal
                      ? '¿Registrar pago total de ${_fmt(_montoIngresado)}?'
                      : '¿Registrar abono de ${_fmt(_montoIngresado)}?\nQuedarán ${_fmt(_queda)} pendientes.',
              style: _dm(14, FontWeight.w400, _C.ts),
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

  // ════════════════════════════════════════════════════════
  // REGISTRAR — permite monto = 0 (sin pago)
  // ════════════════════════════════════════════════════════
  Future<void> _registrar(PedidoRecord pedidoStream) async {
    if (_model.formKey.currentState == null || !_model.formKey.currentState!.validate()) return;

    final ok = await _confirmDialog();
    if (!ok) return;

    final monto = _montoIngresado;
    final montoInt = monto.toInt();

    await widget.refpedido!.update({
      ...createPedidoRecordData(
        deuda: ((_total) - monto).toInt(),
        abono: montoInt,
      ),
      ...mapToFirestore({'monto': FieldValue.increment(-montoInt)}),
    });

    _model.rodcto = await PedidoRecord.getDocumentOnce(widget.refpedido!);

    await AbonosRecord.collection.doc().set(createAbonosRecordData(
          nombre: widget.nombre,
          cantidad: montoInt,
          fecha: functions.fechaa(getCurrentTimestamp.toString()),
          ref: widget.refpedido,
          whasapp: widget.numero,
        ));

    Navigator.pop(context);

    _model.link4 = await actions.generarFacturaDesdeReferencias(
      pedidoStream.productoselec.toList(),
      widget.nombre!,
      widget.numero!.toString(),
      valueOrDefault<String>(FFAppState().CODIGORAMDON.toString(), '1111'),
    );

    FFAppState().mensajecodificado = (String v1, String v2, String v3) {
      return Uri.encodeComponent('$v1\n$v2\n$v3');
    }('Hola', widget.nombre!, _model.link4!);

    safeSetState(() {});
    await launchURL(_model.link4!);

    FFAppState().roduct = [];
    FFAppState().CODIGORAMDON = 0;
    safeSetState(() {});

    context.pushNamed(
      CrearPedidoWidget.routeName,
      queryParameters: {
        'ref': serializeParam(_model.rodcto!.crerador, ParamType.DocumentReference),
      }.withoutNulls,
    );
  }

  // ════════════════════════════════════════════════════════
  // BUILD
  // ════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();
    return StreamBuilder<PedidoRecord>(
      stream: PedidoRecord.getDocument(widget.refpedido!),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Center(child: SpinKitRotatingPlain(color: _C.amber, size: 44));
        }
        final pedido = snapshot.data!;

        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 460),
            decoration: BoxDecoration(
              color: _C.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: _C.border2),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 40, offset: const Offset(0, 16)),
              ],
            ),
            child: Form(
              key: _model.formKey,
              autovalidateMode: AutovalidateMode.disabled,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _header(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _resumenCard(),
                        const SizedBox(height: 16),
                        _inputMonto(),
                        const SizedBox(height: 14),
                        if (_montoIngresado > 0) ...[
                          _previewDesglose(),
                          const SizedBox(height: 14),
                        ],
                        _botonRegistrar(pedido),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ── encabezado ─────────────────────────────────────────
  Widget _header() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: _C.border))),
      child: Row(children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: _C.greenDim,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: _C.green.withOpacity(0.3)),
          ),
          child: const Icon(Icons.payments_rounded, color: _C.green, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Registrar Pago', style: _syne(15, FontWeight.w700, _C.tp)),
            Text('${widget.nombre ?? ''} · Pedido activo', style: _dm(11, FontWeight.w400, _C.tm)),
          ]),
        ),
        GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: _C.surface2,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: _C.border2),
            ),
            child: const Icon(Icons.close_rounded, color: _C.ts, size: 16),
          ),
        ),
      ]),
    );
  }

  // ── resumen del pedido ─────────────────────────────────
  Widget _resumenCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _C.surface2,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _C.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('TOTAL DEL PEDIDO', style: _dm(9, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.8)),
            const SizedBox(height: 4),
            Text(_fmt(_total), style: _syne(22, FontWeight.w800, _C.tp)),
          ]),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _C.redDim,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: _C.red.withOpacity(0.25)),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.pending_actions_rounded, color: _C.red, size: 13),
              const SizedBox(width: 5),
              Text('Pendiente', style: _dm(11, FontWeight.w600, _C.red)),
            ]),
          ),
        ],
      ),
    );
  }

  // ── input de monto ─────────────────────────────────────
  Widget _inputMonto() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Container(width: 4, height: 16, decoration: BoxDecoration(color: _C.amber, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 10),
        Text('¿Cuánto va a pagar?', style: _dm(13, FontWeight.w600, _C.tp)),
        const Spacer(),
        GestureDetector(
          onTap: () {
            _model.textController!.text = _total.toInt().toString();
            _model.textController!.selection = TextSelection.fromPosition(
              TextPosition(offset: _model.textController!.text.length),
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: _C.greenDim,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: _C.green.withOpacity(0.25)),
            ),
            child: Text('Pagar todo', style: _dm(11, FontWeight.w600, _C.green)),
          ),
        ),
      ]),
      const SizedBox(height: 10),
      TextFormField(
        controller: _model.textController,
        focusNode: _model.textFieldFocusNode,
        keyboardType: const TextInputType.numberWithOptions(decimal: false),
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        style: _dm(20, FontWeight.w600, _C.tp),
        cursorColor: _C.amber,
        decoration: InputDecoration(
          hintText: '0',
          hintStyle: _dm(20, FontWeight.w400, _C.tm),
          prefixIcon: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Text('\$', style: _syne(20, FontWeight.w700, _C.ts)),
          ),
          prefixIconConstraints: const BoxConstraints(minWidth: 0),
          isDense: true,
          filled: true,
          fillColor: _C.surface2,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: _C.border2),
            borderRadius: BorderRadius.circular(10),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: _C.amber.withOpacity(0.6), width: 1.5),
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
    ]);
  }

  // ── preview desglose en tiempo real ───────────────────
  Widget _previewDesglose() {
    final excede = _montoIngresado > _total;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _pagaTotal ? _C.greenDim : _C.surface2,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: excede
              ? _C.red.withOpacity(0.4)
              : _pagaTotal
                  ? _C.green.withOpacity(0.35)
                  : _C.border,
        ),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (!excede) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Progreso del pago', style: _dm(10, FontWeight.w500, _C.tm).copyWith(letterSpacing: 0.6)),
              Text('${(_pct * 100).round()}%', style: _dm(10, FontWeight.w700, _pagaTotal ? _C.green : _C.amber)),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: _pct,
              minHeight: 5,
              backgroundColor: _C.surface3,
              color: _pagaTotal ? _C.green : _C.amber,
            ),
          ),
          const SizedBox(height: 14),
        ],
        _desgloseFila(
          icon: Icons.check_circle_outline_rounded,
          label: 'Paga ahora',
          value: _montoIngresado,
          color: excede ? _C.red : _C.green,
          bold: true,
        ),
        const SizedBox(height: 8),
        Container(height: 1, color: _C.border),
        const SizedBox(height: 8),
        if (!excede) ...[
          _desgloseFila(
            icon: _pagaTotal ? Icons.task_alt_rounded : Icons.pending_actions_rounded,
            label: _pagaTotal ? '¡Pagado en su totalidad!' : 'Queda pendiente',
            value: _queda,
            color: _pagaTotal ? _C.green : _C.red,
            bold: false,
          ),
        ] else ...[
          Row(children: [
            const Icon(Icons.warning_amber_rounded, color: _C.red, size: 15),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                'El monto excede la deuda en \$${_fmt(_montoIngresado - _total)}',
                style: _dm(12, FontWeight.w500, _C.red),
              ),
            ),
          ]),
        ],
      ]),
    );
  }

  Widget _desgloseFila({
    required IconData icon,
    required String label,
    required double value,
    required Color color,
    required bool bold,
  }) {
    return Row(children: [
      Icon(icon, color: color, size: 15),
      const SizedBox(width: 8),
      Expanded(child: Text(label, style: _dm(12, FontWeight.w500, _C.ts))),
      Text(
        _fmt(value),
        style: bold ? _syne(15, FontWeight.w800, color) : _dm(13, FontWeight.w600, color),
      ),
    ]);
  }

  // ── botón registrar — solo se deshabilita si EXCEDE ───
  Widget _botonRegistrar(PedidoRecord pedido) {
    final excede = _montoIngresado > _total;
    // ✅ FIX: ya no se deshabilita cuando el monto es 0
    final deshabilitado = excede;

    return SizedBox(
      width: double.infinity,
      height: 48,
      child: GestureDetector(
        onTap: deshabilitado ? null : () => _registrar(pedido),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: deshabilitado
                ? _C.tm.withOpacity(0.15)
                : _pagaTotal
                    ? _C.green
                    : _C.amber,
            borderRadius: BorderRadius.circular(12),
            boxShadow: deshabilitado
                ? null
                : [
                    BoxShadow(
                      color: (_pagaTotal ? _C.green : _C.amber).withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          alignment: Alignment.center,
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(
              deshabilitado
                  ? Icons.block_rounded
                  : _pagaTotal
                      ? Icons.task_alt_rounded
                      : Icons.payments_rounded,
              color: deshabilitado ? _C.tm : Colors.black,
              size: 18,
            ),
            const SizedBox(width: 8),
            Text(
              deshabilitado
                  ? 'Monto excede la deuda'
                  : _montoIngresado <= 0
                      ? 'Continuar sin pago' // ← texto cuando es 0
                      : _pagaTotal
                          ? 'Registrar pago total'
                          : 'Registrar abono',
              style: _dm(14, FontWeight.w700, deshabilitado ? _C.tm : Colors.black),
            ),
          ]),
        ),
      ),
    );
  }
}
