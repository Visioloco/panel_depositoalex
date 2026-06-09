import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'abonoalpedido_model.dart';
export 'abonoalpedido_model.dart';

// ══════════════════════════════════════
// PALETA UNIFICADA
// ══════════════════════════════════════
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
  static const tp = Color(0xFFF1F0F5);
  static const ts = Color(0xFF8B8A9B);
  static const tm = Color(0xFF555468);
}

class AbonoalpedidoWidget extends StatefulWidget {
  const AbonoalpedidoWidget({
    super.key,
    this.cantidad,
    this.precio,
    this.refpedido,
    required this.nombre,
    required this.numero,
  });

  final double? cantidad;
  final double? precio;
  final DocumentReference? refpedido;
  final String? nombre;
  final int? numero;

  @override
  State<AbonoalpedidoWidget> createState() => _AbonoalpedidoWidgetState();
}

class _AbonoalpedidoWidgetState extends State<AbonoalpedidoWidget> with SingleTickerProviderStateMixin {
  late AbonoalpedidoModel _model;
  final TextEditingController _montoCtrl = TextEditingController();
  final FocusNode _montoFocus = FocusNode();

  bool _cargando = false;
  String? _error;

  // ── Animación de entrada ──────────────────────────────
  late AnimationController _animCtrl;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AbonoalpedidoModel());

    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 320),
    );
    _fadeAnim = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      safeSetState(() {});
      _animCtrl.forward();
    });
  }

  @override
  void dispose() {
    _model.maybeDispose();
    _montoCtrl.dispose();
    _montoFocus.dispose();
    _animCtrl.dispose();
    super.dispose();
  }

  // ── helpers tipográficos ──────────────────────────────
  TextStyle _syne(double size, FontWeight w, Color c) => GoogleFonts.syne(fontSize: size, fontWeight: w, color: c, letterSpacing: -0.3);

  TextStyle _dm(double size, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: size, fontWeight: w, color: c);

  // ── snackbar ──────────────────────────────────────────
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

  // ── diálogo de confirmación ───────────────────────────
  Future<bool> _confirmDialog({required double monto, required bool esTotal}) async {
    final fmt = formatNumber(
      monto,
      formatType: FormatType.decimal,
      decimalType: DecimalType.periodDecimal,
    );
    return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: _C.surface2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: _C.border2),
            ),
            title: Text(
              esTotal ? 'Liquidar pedido' : 'Confirmar abono',
              style: _syne(16, FontWeight.w700, _C.tp),
            ),
            content: Text(
              esTotal ? '¿Registrar el pago total del pedido por \$$fmt?' : '¿Registrar un abono de \$$fmt al pedido?',
              style: _dm(14, FontWeight.w400, _C.ts),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text('Cancelar', style: _dm(13, FontWeight.w500, _C.tm)),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text('Confirmar', style: _dm(13, FontWeight.w600, _C.amber)),
              ),
            ],
          ),
        ) ??
        false;
  }

  // ── validación del campo ──────────────────────────────
  String? _validar(String valor, double deuda) {
    if (valor.trim().isEmpty) return 'Ingresa un monto';
    final parsed = double.tryParse(valor.replaceAll(',', '.'));
    if (parsed == null || parsed <= 0) return 'Monto inválido';
    if (parsed > deuda)
      return 'El abono no puede superar la deuda (\$${formatNumber(deuda, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal)})';
    return null;
  }

  // ── lógica principal ──────────────────────────────────
  Future<void> _registrarAbono(PedidoRecord pedido, ClientesRecord cliente) async {
    final deuda = (pedido.monto ?? 0).toDouble();
    final rawInput = _montoCtrl.text.trim();

    final errorMsg = _validar(rawInput, deuda);
    if (errorMsg != null) {
      setState(() => _error = errorMsg);
      return;
    }
    setState(() => _error = null);

    final monto = double.parse(rawInput.replaceAll(',', '.'));
    final esTotal = monto >= deuda;

    final ok = await _confirmDialog(monto: monto, esTotal: esTotal);
    if (!ok) return;

    setState(() => _cargando = true);

    try {
      final nuevaDeuda = (deuda - monto).clamp(0.0, double.infinity);

      // 1. Actualizar pedido
      await widget.refpedido!.update({
        ...createPedidoRecordData(
          deuda: nuevaDeuda.round(),
          monto: nuevaDeuda.round(),
        ),
        ...mapToFirestore({'Abono': FieldValue.increment(monto.round())}),
      });

      // 2. Registrar abono
      await AbonosRecord.collection.doc().set(createAbonosRecordData(
            nombre: widget.nombre,
            cantidad: monto.round(),
            fecha: functions.fechaa(getCurrentTimestamp.toString()),
            ref: widget.refpedido,
            whasapp: widget.numero,
          ));

      // 3. Snapshot actualizado
      final pedidoActualizado = await PedidoRecord.getDocumentOnce(widget.refpedido!);

      if (!mounted) return;
      Navigator.pop(context);

      // 4. WhatsApp
      final saldoFmt = formatNumber(
        pedidoActualizado.monto,
        formatType: FormatType.decimal,
        decimalType: DecimalType.periodDecimal,
      );
      final montoFmt = formatNumber(
        monto,
        formatType: FormatType.decimal,
        decimalType: DecimalType.periodDecimal,
      );

      final mensajeWA = esTotal
          ? '👋 Hola ${widget.nombre}, tu pago total de \$$montoFmt 💰 fue registrado exitosamente ✅.\n'
              '🎉 Tu pedido quedó completamente liquidado.\n'
              '¡Gracias por tu confianza! 🙌'
          : '👋 Hola ${widget.nombre}, tu abono de \$$montoFmt 💰 fue registrado exitosamente ✅.\n'
              '💼 Tu saldo pendiente es de \$$saldoFmt 💸.\n'
              '¡Gracias por tu confianza! 🙌';

      await launchURL(
        'https://wa.me/57${widget.numero}?text=${Uri.encodeComponent(mensajeWA)}',
      );

      // 5. Notificación push
      final montoFmtPush = formatNumber(
        monto,
        formatType: FormatType.decimal,
        decimalType: DecimalType.automatic,
        currency: '\$',
      );
      await actions.enviarNotificacionPedido(
        cliente.onesignalId,
        'Hola, ${cliente.nombre}. Hemos registrado tu abono de $montoFmtPush '
        'en Depósito Alex. Pedido: ${pedido.codigo}',
        pedido.codigo.toString(),
      );

      context.safePop();
    } catch (e) {
      if (mounted) {
        setState(() => _cargando = false);
        _toast('Error al registrar el abono. Intenta nuevamente.', accent: _C.red);
      }
    }
  }

  // ════════════════════════════════════════════════════════
  // BUILD
  // ════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<PedidoRecord>(
      stream: PedidoRecord.getDocument(widget.refpedido!),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Center(child: SpinKitRotatingPlain(color: _C.amber, size: 44));
        }

        final pedido = snapshot.data!;

        return FadeTransition(
          opacity: _fadeAnim,
          child: SlideTransition(
            position: _slideAnim,
            child: Dialog(
              backgroundColor: Colors.transparent,
              elevation: 0,
              insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 440),
                decoration: BoxDecoration(
                  color: _C.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: _C.border2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 40,
                      offset: const Offset(0, 16),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _header(),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _montoCard(pedido),
                          const SizedBox(height: 16),
                          _campoAbono(pedido),
                          if (_error != null) ...[
                            const SizedBox(height: 8),
                            _errorLabel(_error!),
                          ],
                          const SizedBox(height: 12),
                          _infoRow(),
                          const SizedBox(height: 20),
                          _botonesAccion(pedido),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // ── encabezado ────────────────────────────────────────
  Widget _header() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: _C.border)),
      ),
      child: Row(children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: _C.amberDim,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: _C.amber.withOpacity(0.3)),
          ),
          child: const Icon(Icons.account_balance_wallet_rounded, color: _C.amber, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Registrar Abono', style: _syne(15, FontWeight.w700, _C.tp)),
            Text('Pago parcial o total del pedido', style: _dm(11, FontWeight.w400, _C.tm)),
          ]),
        ),
        GestureDetector(
          onTap: _cargando ? null : () => Navigator.of(context).pop(),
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

  // ── card deuda actual ─────────────────────────────────
  Widget _montoCard(PedidoRecord pedido) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _C.surface2,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _C.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(children: [
            const Icon(Icons.receipt_long_rounded, color: _C.ts, size: 16),
            const SizedBox(width: 8),
            Text('Deuda pendiente', style: _dm(13, FontWeight.w500, _C.ts)),
          ]),
          Text(
            formatNumber(
              pedido.monto,
              formatType: FormatType.decimal,
              decimalType: DecimalType.periodDecimal,
            ),
            style: _syne(18, FontWeight.w800, _C.amber),
          ),
        ],
      ),
    );
  }

  // ── campo de ingreso de abono ─────────────────────────
  Widget _campoAbono(PedidoRecord pedido) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Monto del abono', style: _dm(12, FontWeight.w600, _C.ts)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: _C.surface2,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _error != null
                  ? _C.red.withOpacity(0.5)
                  : _montoFocus.hasFocus
                      ? _C.amber.withOpacity(0.4)
                      : _C.border2,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                decoration: const BoxDecoration(
                  border: Border(right: BorderSide(color: _C.border2)),
                ),
                child: Text('\$', style: _syne(16, FontWeight.w700, _C.amber)),
              ),
              Expanded(
                child: TextField(
                  controller: _montoCtrl,
                  focusNode: _montoFocus,
                  enabled: !_cargando,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],
                  style: _syne(16, FontWeight.w700, _C.tp),
                  cursorColor: _C.amber,
                  decoration: InputDecoration(
                    hintText: '0.00',
                    hintStyle: _syne(16, FontWeight.w700, _C.tm),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  ),
                  onChanged: (_) {
                    if (_error != null) setState(() => _error = null);
                  },
                ),
              ),
              GestureDetector(
                onTap: _cargando
                    ? null
                    : () {
                        final deudaStr = (pedido.monto ?? 0).toDouble().toStringAsFixed(2).replaceAll(',', '.');
                        _montoCtrl.text = deudaStr;
                        setState(() => _error = null);
                      },
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: _C.greenDim,
                    borderRadius: BorderRadius.circular(7),
                    border: Border.all(color: _C.green.withOpacity(0.3)),
                  ),
                  child: Text('Total', style: _dm(11, FontWeight.w600, _C.green)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── etiqueta de error ─────────────────────────────────
  Widget _errorLabel(String msg) {
    return Row(children: [
      const Icon(Icons.error_outline_rounded, color: _C.red, size: 13),
      const SizedBox(width: 5),
      Text(msg, style: _dm(11, FontWeight.w500, _C.red)),
    ]);
  }

  // ── info pill ─────────────────────────────────────────
  Widget _infoRow() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: _C.amberDim,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: _C.amber.withOpacity(0.2)),
      ),
      child: Row(children: [
        const Icon(Icons.info_outline_rounded, color: _C.amber, size: 15),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            'Se enviará notificación y mensaje de WhatsApp al cliente tras confirmar.',
            style: _dm(11, FontWeight.w400, _C.amber),
          ),
        ),
      ]),
    );
  }

  // ── botones acción ────────────────────────────────────
  Widget _botonesAccion(PedidoRecord pedido) {
    return StreamBuilder<ClientesRecord>(
      stream: ClientesRecord.getDocument(pedido.crerador!),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Center(child: SpinKitRotatingPlain(color: _C.amber, size: 28));
        }

        final cliente = snapshot.data!;

        return Row(
          children: [
            Expanded(
              flex: 2,
              child: GestureDetector(
                onTap: _cargando ? null : () => Navigator.of(context).pop(),
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: _C.surface2,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: _C.border2),
                  ),
                  alignment: Alignment.center,
                  child: Text('Cancelar', style: _dm(13, FontWeight.w600, _C.ts)),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 3,
              child: GestureDetector(
                onTap: _cargando ? null : () => _registrarAbono(pedido, cliente),
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: _cargando ? _C.green.withOpacity(0.5) : _C.green,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: _cargando
                        ? []
                        : [
                            BoxShadow(
                              color: _C.green.withOpacity(0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                  ),
                  alignment: Alignment.center,
                  child: _cargando
                      ? const SpinKitRotatingPlain(color: Colors.white, size: 22)
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.check_circle_rounded, color: Colors.white, size: 18),
                            const SizedBox(width: 8),
                            Text('Registrar', style: _dm(14, FontWeight.w700, Colors.white)),
                          ],
                        ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
