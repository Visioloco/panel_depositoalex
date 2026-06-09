import '/backend/backend.dart';
import '/components/envase_c/envase_c_widget.dart';
import '/components/noexiste/noexiste_widget.dart';
import '/components/side_bar_nav/side_bar_nav_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'envase_model.dart';
export 'envase_model.dart';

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

class EnvaseWidget extends StatefulWidget {
  const EnvaseWidget({super.key});

  static String routeName = 'ENVASE';
  static String routePath = 'envase';

  @override
  State<EnvaseWidget> createState() => _EnvaseWidgetState();
}

class _EnvaseWidgetState extends State<EnvaseWidget> {
  late EnvaseModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EnvaseModel());
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  // ── helpers tipograficos ───────────────────────────────
  TextStyle _syne(double size, FontWeight w, Color c) => GoogleFonts.syne(fontSize: size, fontWeight: w, color: c, letterSpacing: -0.3);

  TextStyle _dm(double size, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: size, fontWeight: w, color: c);

  // ── spinner ────────────────────────────────────────────
  Widget _spinner({double size = 36}) => Center(child: SpinKitRotatingPlain(color: _C.amber, size: size));

  // ── abrir dialogo de recogida ──────────────────────────
  Future<void> _openEnvaseC(BuildContext context, DocumentReference ref) async {
    await showDialog(
      context: context,
      builder: (ctx) => Dialog(
        elevation: 0,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
        backgroundColor: Colors.transparent,
        child: GestureDetector(
          onTap: () {
            FocusScope.of(ctx).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: EnvaseCWidget(ref: ref),
        ),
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
                automaticallyImplyLeading: false,
                title: Text('Envase', style: _syne(20, FontWeight.w700, _C.tp)),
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
                child: SideBarNavWidget(sesion: 15),
              ),
              Expanded(
                child: StreamBuilder<List<EnvaseRecord>>(
                  stream: queryEnvaseRecord(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return _spinner();
                    }
                    final lista = snapshot.data!;

                    return SingleChildScrollView(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _topBar(lista.length),
                          const SizedBox(height: 24),
                          lista.isEmpty ? const NoexisteWidget() : _envaseTable(lista),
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

  // ════════════════════════════════════════════════════════
  // TOP BAR
  // ════════════════════════════════════════════════════════
  Widget _topBar(int total) {
    return Row(children: [
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
            'ENVASE',
            style: _syne(26, FontWeight.w800, _C.tp).copyWith(letterSpacing: 1.2),
          ),
          const SizedBox(height: 4),
          Text('Control de envases por cliente', style: _dm(13, FontWeight.w400, _C.tm)),
        ]),
      ),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: _C.greenDim,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _C.green.withOpacity(0.35)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.inventory_2_rounded, color: _C.green, size: 15),
          const SizedBox(width: 6),
          Text('$total clientes', style: _dm(12, FontWeight.w600, _C.green)),
        ]),
      ),
    ]);
  }

  // ════════════════════════════════════════════════════════
  // TABLA DE ENVASES
  // ════════════════════════════════════════════════════════
  Widget _envaseTable(List<EnvaseRecord> lista) {
    return Container(
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _C.border),
      ),
      child: Column(children: [
        // ── header tabla ──
        Container(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: _C.border)),
          ),
          child: Row(children: [
            Text('Inventario de Envases', style: _syne(15, FontWeight.w700, _C.tp)),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: _C.amberDim,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: _C.amber.withOpacity(0.3)),
              ),
              child: Text('${lista.length} registros', style: _dm(11, FontWeight.w600, _C.amber)),
            ),
          ]),
        ),
        // ── cabecera columnas ──
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          color: _C.surface2,
          child: Row(children: [
            Expanded(flex: 4, child: _colHead('Cliente')),
            Expanded(flex: 2, child: _colHead('Cantidad')),
            SizedBox(width: 44, child: _colHead('Edit')),
            const SizedBox(width: 10),
            SizedBox(width: 44, child: _colHead('WA')),
          ]),
        ),
        // ── filas ──
        ...lista.asMap().entries.map((entry) {
          final i = entry.key;
          final item = entry.value;
          final isLast = i == lista.length - 1;
          return _tableRow(item, i, isLast);
        }).toList(),
      ]),
    );
  }

  Widget _colHead(String t) => Text(t.toUpperCase(), style: _dm(9, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.8));

  Widget _tableRow(EnvaseRecord item, int i, bool isLast) {
    // Nivel de alerta segun cantidad
    final cantidad = item.cantidad;
    final Color cantColor = cantidad <= 0
        ? _C.red
        : cantidad <= 5
            ? _C.amber
            : _C.green;

    return Container(
      decoration: BoxDecoration(
        color: i % 2 == 0 ? _C.surface : _C.surface2,
        borderRadius: isLast ? const BorderRadius.vertical(bottom: Radius.circular(16)) : BorderRadius.zero,
        border: isLast ? null : const Border(bottom: BorderSide(color: _C.border)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(children: [
        // nombre cliente
        Expanded(
          flex: 4,
          child: Row(children: [
            Container(
              width: 6,
              height: 6,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(color: cantColor, shape: BoxShape.circle),
            ),
            Expanded(
              child: Text(
                item.nombrecliente,
                style: _dm(13, FontWeight.w500, _C.tp),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ]),
        ),
        // cantidad
        Expanded(
          flex: 2,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: cantColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: cantColor.withOpacity(0.2)),
            ),
            child: Text(
              '${item.cantidad} und',
              style: _dm(12, FontWeight.w700, cantColor),
            ),
          ),
        ),
        const SizedBox(width: 10),
        // boton editar
        _iconBtn(
          icon: FontAwesomeIcons.penToSquare,
          color: _C.blue,
          dim: _C.blueDim,
          onTap: () => _openEnvaseC(context, item.reference),
        ),
        const SizedBox(width: 8),
        // boton whatsapp
        _iconBtn(
          icon: FontAwesomeIcons.whatsapp,
          color: const Color(0xFF25D366),
          dim: const Color(0x1A25D366),
          onTap: () async {
            await actions.enviarWhatsApp(
              item.nombrecliente,
              item.telefono.toString(),
              item.cantidad.toString(),
            );
          },
        ),
      ]),
    );
  }

  Widget _iconBtn({
    required IconData icon,
    required Color color,
    required Color dim,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: dim,
          borderRadius: BorderRadius.circular(9),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Center(
          child: FaIcon(icon, size: 15, color: color),
        ),
      ),
    );
  }
}
