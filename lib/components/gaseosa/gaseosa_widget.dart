import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'gaseosa_model.dart';
export 'gaseosa_model.dart';

// ══════════════════════════════════════
// PALETA UNIFICADA
// ══════════════════════════════════════
class _C {
  static const bg = Color(0xFF09090F);
  static const surface = Color(0xFF111118);
  static const surface2 = Color(0xFF16161F);
  static const border = Color(0x12FFFFFF);
  static const border2 = Color(0x1FFFFFFF);
  static const amber = Color(0xFFF5A623);
  static const amberDim = Color(0x1FF5A623);
  static const blue = Color(0xFF6366F1);
  static const blueDim = Color(0x1A6366F1);
  static const tp = Color(0xFFF1F0F5);
  static const ts = Color(0xFF8B8A9B);
  static const tm = Color(0xFF555468);
}

enum _DestinoBodega { alcohol, gaseosa }

class GaseosaWidget extends StatefulWidget {
  const GaseosaWidget({super.key});

  @override
  State<GaseosaWidget> createState() => _GaseosaWidgetState();
}

class _GaseosaWidgetState extends State<GaseosaWidget> {
  late GaseosaModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GaseosaModel());
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  // ── helpers tipográficos ───────────────────────────────
  TextStyle _syne(double size, FontWeight w, Color c) => GoogleFonts.syne(fontSize: size, fontWeight: w, color: c, letterSpacing: -0.3);

  TextStyle _dm(double size, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: size, fontWeight: w, color: c);

  // ── navegar según destino ──────────────────────────────
  void _navegar(_DestinoBodega destino) {
    Navigator.of(context).pop();
    context.pushNamed(
      destino == _DestinoBodega.alcohol ? BodegaWidget.routeName : BodegaGASEOSAWidget.routeName,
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
                  Expanded(child: _destinoCard(_DestinoBodega.alcohol)),
                  const SizedBox(width: 14),
                  Expanded(child: _destinoCard(_DestinoBodega.gaseosa)),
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
          child: const Icon(Icons.warehouse_rounded, color: _C.amber, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Ir a Bodega', style: _syne(15, FontWeight.w700, _C.tp)),
            Text('Selecciona el módulo de bodega', style: _dm(11, FontWeight.w400, _C.tm)),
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

  // ── card de destino ────────────────────────────────────
  Widget _destinoCard(_DestinoBodega destino) {
    final isAlcohol = destino == _DestinoBodega.alcohol;

    final label = isAlcohol ? 'Alcohol' : 'Gaseosa';
    final desc = isAlcohol ? 'Licores y destilados' : 'Bebidas no alcohólicas';
    final accent = isAlcohol ? _C.amber : _C.blue;
    final accentDim = isAlcohol ? _C.amberDim : _C.blueDim;
    final icon = isAlcohol ? FontAwesomeIcons.wineBottle : FontAwesomeIcons.bottleWater;

    return GestureDetector(
      onTap: () => _navegar(destino),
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
              child: Center(child: FaIcon(icon, color: accent, size: 22)),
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
                'Entrar',
                style: _dm(11, FontWeight.w700, isAlcohol ? Colors.black : Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
