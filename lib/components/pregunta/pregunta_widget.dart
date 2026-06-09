import '/components/crear_pedidoo/crear_pedidoo_widget.dart';
import '/components/crearpedio_gaseosa/crearpedio_gaseosa_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pregunta_model.dart';
export 'pregunta_model.dart';

// ══════════════════════════════════════
// PALETA UNIFICADA (igual que BodegaWidget)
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
  static const blue = Color(0xFF6366F1);
  static const blueDim = Color(0x1A6366F1);
  static const tp = Color(0xFFF1F0F5);
  static const ts = Color(0xFF8B8A9B);
  static const tm = Color(0xFF555468);
}

class PreguntaWidget extends StatefulWidget {
  const PreguntaWidget({
    super.key,
    required this.refcliente,
    required this.bodegaref,
    required this.nombre,
    required this.numero,
    required this.idonsignal,
  });

  final DocumentReference? refcliente;
  final List<DocumentReference>? bodegaref;
  final String? nombre;
  final int? numero;
  final String? idonsignal;

  @override
  State<PreguntaWidget> createState() => _PreguntaWidgetState();
}

class _PreguntaWidgetState extends State<PreguntaWidget> {
  late PreguntaModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PreguntaModel());
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  // ── helpers tipográficos (igual que Bodega) ────────────
  TextStyle _syne(double size, FontWeight w, Color c) => GoogleFonts.syne(fontSize: size, fontWeight: w, color: c, letterSpacing: -0.3);

  TextStyle _dm(double size, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: size, fontWeight: w, color: c);

  // ── abrir diálogo ──────────────────────────────────────
  Future<void> _openDialog(Widget child) async {
    await showDialog(
      context: context,
      builder: (ctx) => Dialog(
        elevation: 0,
        insetPadding: EdgeInsets.zero,
        backgroundColor: Colors.transparent,
        child: child,
      ),
    );
  }

  // ════════════════════════════════════════════════════════
  // BUILD
  // ════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 420),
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
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: Row(
                children: [
                  Expanded(child: _tipoCard(tipo: _TipoPedido.alcohol)),
                  const SizedBox(width: 14),
                  Expanded(child: _tipoCard(tipo: _TipoPedido.gaseosa)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── encabezado del modal ───────────────────────────────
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
          child: const Icon(Icons.receipt_long_rounded, color: _C.amber, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Nuevo Pedido', style: _syne(15, FontWeight.w700, _C.tp)),
            Text('Selecciona el tipo de pedido', style: _dm(11, FontWeight.w400, _C.tm)),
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

  // ── card de tipo de pedido ─────────────────────────────
  Widget _tipoCard({required _TipoPedido tipo}) {
    final isAlcohol = tipo == _TipoPedido.alcohol;

    final label = isAlcohol ? 'Alcohol' : 'Gaseosa';
    final icon = FontAwesomeIcons.wineBottle;
    final accent = isAlcohol ? _C.amber : _C.blue;
    final accentDim = isAlcohol ? _C.amberDim : _C.blueDim;
    final desc = isAlcohol ? 'Licores y destilados' : 'Bebidas no alcohólicas';

    return GestureDetector(
      onTap: () async {
        Navigator.of(context).pop(); // cierra este modal primero
        await _openDialog(
          isAlcohol
              ? CrearPedidooWidget(
                  ref: widget.refcliente!,
                  nombre: widget.nombre!,
                  numero: widget.numero!,
                  bodega: widget.bodegaref!,
                  idonesigna: widget.idonsignal!,
                )
              : CrearpedioGaseosaWidget(
                  ref: widget.refcliente!,
                  nombre: widget.nombre!,
                  numero: widget.numero!,
                  bodega: widget.bodegaref!,
                  idonesignal: widget.idonsignal!,
                ),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        decoration: BoxDecoration(
          color: accentDim,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: accent.withOpacity(0.25)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: accent.withOpacity(0.15),
                shape: BoxShape.circle,
                border: Border.all(color: accent.withOpacity(0.3)),
              ),
              child: Center(
                child: FaIcon(icon, color: accent, size: 22),
              ),
            ),
            const SizedBox(height: 14),
            Text(label, style: _syne(16, FontWeight.w700, _C.tp)),
            const SizedBox(height: 4),
            Text(
              desc,
              style: _dm(11, FontWeight.w400, _C.ts),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: accent,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Seleccionar',
                style: _dm(11, FontWeight.w700, isAlcohol ? Colors.black : Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── enum interno ───────────────────────────────────────
enum _TipoPedido { alcohol, gaseosa }
