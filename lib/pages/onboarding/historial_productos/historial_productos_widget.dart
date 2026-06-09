import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'historial_productos_model.dart';
export 'historial_productos_model.dart';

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

class HistorialProductosWidget extends StatefulWidget {
  const HistorialProductosWidget({super.key});

  static String routeName = 'HistorialProductos';
  static String routePath = 'historialProductos';

  @override
  State<HistorialProductosWidget> createState() => _HistorialProductosWidgetState();
}

class _HistorialProductosWidgetState extends State<HistorialProductosWidget> {
  late HistorialProductosModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HistorialProductosModel());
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
  Widget _spinner() => Center(child: SpinKitRotatingPlain(color: _C.amber, size: 36));

  // ── date picker theming ────────────────────────────────
  Future<DateTime?> _pickDate({DateTime? firstDate}) async {
    return showDatePicker(
      context: context,
      initialDate: getCurrentTimestamp,
      firstDate: firstDate ?? DateTime(1900),
      lastDate: DateTime(2050),
      builder: (context, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: const ColorScheme.dark(
            primary: _C.amber,
            onPrimary: Colors.black,
            surface: _C.surface2,
            onSurface: _C.tp,
          ),
          dialogBackgroundColor: _C.surface2,
        ),
        child: child!,
      ),
    );
  }

  // ── boton de fecha ─────────────────────────────────────
  Widget _dateBtn({
    required String label,
    required DateTime? date,
    required VoidCallback onTap,
  }) {
    final hasDate = date != null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: _C.surface2,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: hasDate ? _C.amber.withOpacity(0.5) : _C.border2),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(
            Icons.calendar_month_rounded,
            color: hasDate ? _C.amber : _C.ts,
            size: 18,
          ),
          const SizedBox(width: 10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(
              label.toUpperCase(),
              style: _dm(9, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.8),
            ),
            const SizedBox(height: 2),
            Text(
              hasDate ? dateTimeFormat('yMMMd', date, locale: FFLocalizations.of(context).languageCode) : 'Seleccionar...',
              style: _dm(13, FontWeight.w600, hasDate ? _C.amber : _C.ts),
            ),
          ]),
        ]),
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
        body: SafeArea(
          top: true,
          child: StreamBuilder<List<ProductosRecord>>(
            stream: queryProductosRecord(
              queryBuilder: (q) => q
                  .where('fechaa',
                      isGreaterThanOrEqualTo: dateTimeFormat(
                        'yyyy-MM-dd',
                        _model.datePicked1,
                        locale: FFLocalizations.of(context).languageCode,
                      ))
                  .where('fechaa',
                      isLessThanOrEqualTo: dateTimeFormat(
                        'yyyy-MM-dd',
                        _model.datePicked2,
                        locale: FFLocalizations.of(context).languageCode,
                      )),
            ),
            builder: (context, snapshot) {
              final lista = snapshot.data ?? [];
              final isLoading = !snapshot.hasData;

              return SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _topBar(),
                    const SizedBox(height: 24),
                    _filtroFechas(),
                    const SizedBox(height: 24),
                    if (isLoading)
                      _spinner()
                    else ...[
                      _statsBar(lista),
                      const SizedBox(height: 20),
                      if (lista.isEmpty) _emptyState() else _productosTable(lista),
                    ],
                    const SizedBox(height: 60),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // ════════════════════════════════════════════════════════
  // TOP BAR
  // ════════════════════════════════════════════════════════
  Widget _topBar() {
    return Row(children: [
      GestureDetector(
        onTap: () => context.safePop(),
        child: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: _C.surface2,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: _C.border2),
          ),
          child: const Icon(Icons.arrow_back_rounded, color: _C.tp, size: 18),
        ),
      ),
      const SizedBox(width: 14),
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
            'HISTORIAL',
            style: _syne(26, FontWeight.w800, _C.tp).copyWith(letterSpacing: 1.2),
          ),
          Text('Productos por rango de fecha', style: _dm(13, FontWeight.w400, _C.tm)),
        ]),
      ),
    ]);
  }

  // ════════════════════════════════════════════════════════
  // FILTRO FECHAS
  // ════════════════════════════════════════════════════════
  Widget _filtroFechas() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _C.border),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: _C.blueDim,
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Icon(Icons.date_range_rounded, color: _C.blue, size: 18),
          ),
          const SizedBox(width: 12),
          Text('Rango de Fechas', style: _syne(15, FontWeight.w700, _C.tp)),
        ]),
        const SizedBox(height: 16),
        Divider(height: 1, color: _C.border2),
        const SizedBox(height: 16),
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            _dateBtn(
              label: 'Fecha inicial',
              date: _model.datePicked1,
              onTap: () async {
                final picked = await _pickDate();
                if (picked != null) {
                  safeSetState(() => _model.datePicked1 = DateTime(picked.year, picked.month, picked.day));
                } else if (_model.datePicked1 != null) {
                  safeSetState(() => _model.datePicked1 = getCurrentTimestamp);
                }
              },
            ),
            if (_model.datePicked1 != null)
              _dateBtn(
                label: 'Fecha final',
                date: _model.datePicked2,
                onTap: () async {
                  final picked = await _pickDate(firstDate: getCurrentTimestamp);
                  if (picked != null) {
                    safeSetState(() => _model.datePicked2 = DateTime(picked.year, picked.month, picked.day));
                  } else if (_model.datePicked2 != null) {
                    safeSetState(() => _model.datePicked2 = getCurrentTimestamp);
                  }
                },
              ),
          ],
        ),
      ]),
    );
  }

  // ════════════════════════════════════════════════════════
  // BARRA DE ESTADISTICAS
  // ════════════════════════════════════════════════════════
  Widget _statsBar(List<ProductosRecord> lista) {
    final totalUnidades = functions.listaTotal(lista.map((e) => e.cantidad).toList());
    final totalPrecio = functions.listaTotal(lista.map((e) => e.precio).toList());

    return Row(children: [
      Expanded(
        child: _statCard(
          label: 'Registros',
          value: lista.length.toString(),
          icon: Icons.list_alt_rounded,
          accent: _C.blue,
          dim: _C.blueDim,
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: _statCard(
          label: 'Total Unidades',
          value: totalUnidades.toString(),
          icon: Icons.inventory_2_rounded,
          accent: _C.amber,
          dim: _C.amberDim,
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: _statCard(
          label: 'Valor Total',
          value: formatNumber(totalPrecio, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
          icon: Icons.monetization_on_rounded,
          accent: _C.green,
          dim: _C.greenDim,
        ),
      ),
    ]);
  }

  Widget _statCard({
    required String label,
    required String value,
    required IconData icon,
    required Color accent,
    required Color dim,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _C.border),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(label.toUpperCase(), style: _dm(9, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.9)),
          Icon(icon, color: accent.withOpacity(0.3), size: 18),
        ]),
        const SizedBox(height: 8),
        Text(value, style: _syne(22, FontWeight.w800, accent)),
      ]),
    );
  }

  // ════════════════════════════════════════════════════════
  // TABLA DE PRODUCTOS
  // ════════════════════════════════════════════════════════
  Widget _productosTable(List<ProductosRecord> lista) {
    return Container(
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _C.border),
      ),
      child: Column(children: [
        // ── header ──
        Container(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: _C.border)),
          ),
          child: Row(children: [
            Text('Productos del Periodo', style: _syne(15, FontWeight.w700, _C.tp)),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: _C.amberDim,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: _C.amber.withOpacity(0.3)),
              ),
              child: Text('${lista.length} items', style: _dm(11, FontWeight.w600, _C.amber)),
            ),
          ]),
        ),
        // ── cabecera columnas ──
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          color: _C.surface2,
          child: Row(children: [
            Expanded(flex: 3, child: _colHead('Producto')),
            Expanded(flex: 1, child: _colHead('Cant.')),
            Expanded(flex: 2, child: _colHead('P. Costo')),
            Expanded(flex: 2, child: _colHead('P. Cliente')),
            Expanded(flex: 2, child: _colHead('Descripcion')),
            Expanded(flex: 2, child: _colHead('Fecha')),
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

  Widget _tableRow(ProductosRecord item, int i, bool isLast) {
    return Container(
      decoration: BoxDecoration(
        color: i % 2 == 0 ? _C.surface : _C.surface2,
        borderRadius: isLast ? const BorderRadius.vertical(bottom: Radius.circular(16)) : BorderRadius.zero,
        border: isLast ? null : const Border(bottom: BorderSide(color: _C.border)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(children: [
        // nombre
        Expanded(
          flex: 3,
          child: Row(children: [
            Container(
              width: 6,
              height: 6,
              margin: const EdgeInsets.only(right: 8),
              decoration: const BoxDecoration(color: _C.amber, shape: BoxShape.circle),
            ),
            Expanded(
              child: Text(item.nombre, style: _dm(13, FontWeight.w600, _C.tp), overflow: TextOverflow.ellipsis),
            ),
          ]),
        ),
        // cantidad
        Expanded(
          flex: 1,
          child: Text('${item.cantidad}', style: _dm(13, FontWeight.w400, _C.ts)),
        ),
        // precio costo
        Expanded(
          flex: 2,
          child: Text(
            formatNumber(item.precio, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
            style: _dm(13, FontWeight.w400, _C.ts),
          ),
        ),
        // precio cliente
        Expanded(
          flex: 2,
          child: Text(
            formatNumber(item.preciocliente, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
            style: _syne(13, FontWeight.w700, _C.green),
          ),
        ),
        // descripcion
        Expanded(
          flex: 2,
          child: Text(item.descripcion, style: _dm(12, FontWeight.w400, _C.ts), overflow: TextOverflow.ellipsis),
        ),
        // fecha
        Expanded(
          flex: 2,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: _C.blueDim,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(item.fechaa, style: _dm(11, FontWeight.w600, _C.blue), overflow: TextOverflow.ellipsis),
          ),
        ),
      ]),
    );
  }

  // ── estado vacio ───────────────────────────────────────
  Widget _emptyState() {
    return Container(
      padding: const EdgeInsets.all(48),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _C.border),
      ),
      child: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.history_rounded, size: 52, color: _C.tm),
          const SizedBox(height: 14),
          Text('Sin resultados', style: _syne(16, FontWeight.w700, _C.ts)),
          const SizedBox(height: 6),
          Text(
            _model.datePicked1 == null
                ? 'Selecciona un rango de fechas para ver el historial'
                : 'No hay productos en el rango seleccionado',
            style: _dm(13, FontWeight.w400, _C.tm),
            textAlign: TextAlign.center,
          ),
        ]),
      ),
    );
  }
}
