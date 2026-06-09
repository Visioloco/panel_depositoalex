import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'historial_abonos_model.dart';
export 'historial_abonos_model.dart';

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
  static const waGreen = Color(0xFF25D366);
  static const tp = Color(0xFFF1F0F5);
  static const ts = Color(0xFF8B8A9B);
  static const tm = Color(0xFF555468);
}

class HistorialAbonosWidget extends StatefulWidget {
  const HistorialAbonosWidget({super.key});

  static String routeName = 'HistorialAbonos';
  static String routePath = 'historialAbonos';

  @override
  State<HistorialAbonosWidget> createState() => _HistorialAbonosWidgetState();
}

class _HistorialAbonosWidgetState extends State<HistorialAbonosWidget> {
  late HistorialAbonosModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HistorialAbonosModel());
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  // ── tipografía ─────────────────────────────────────────
  TextStyle _syne(double s, FontWeight w, Color c) => GoogleFonts.syne(fontSize: s, fontWeight: w, color: c, letterSpacing: -0.3);

  TextStyle _dm(double s, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: s, fontWeight: w, color: c);

  // ── spinner ────────────────────────────────────────────
  Widget _spinner({double size = 36}) => Center(child: SpinKitRotatingPlain(color: _C.amber, size: size));

  // ── date picker con tema unificado ─────────────────────
  Future<void> _pickDate({required bool isInicio}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: getCurrentTimestamp,
      firstDate: isInicio ? DateTime(1900) : getCurrentTimestamp,
      lastDate: DateTime(2050),
      builder: (context, child) => wrapInMaterialDatePickerTheme(
        context,
        child!,
        headerBackgroundColor: _C.amber,
        headerForegroundColor: Colors.black,
        headerTextStyle: _syne(28, FontWeight.w700, Colors.black),
        pickerBackgroundColor: _C.surface2,
        pickerForegroundColor: _C.tp,
        selectedDateTimeBackgroundColor: _C.amber,
        selectedDateTimeForegroundColor: Colors.black,
        actionButtonForegroundColor: _C.amber,
        iconSize: 24,
      ),
    );

    if (picked != null) {
      safeSetState(() {
        final date = DateTime(picked.year, picked.month, picked.day);
        if (isInicio) {
          _model.datePicked1 = date;
        } else {
          _model.datePicked2 = date;
        }
      });
    } else {
      safeSetState(() {
        if (isInicio) {
          _model.datePicked1 = getCurrentTimestamp;
        } else {
          _model.datePicked2 = getCurrentTimestamp;
        }
      });
    }
  }

  // ════════════════════════════════════════════════════════
  // BUILD
  // ════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<AbonosRecord>>(
      stream: queryAbonosRecord(
        queryBuilder: (q) => q
            .where('fecha',
                isGreaterThanOrEqualTo: dateTimeFormat(
                  'yyyy-MM-dd',
                  _model.datePicked1,
                  locale: FFLocalizations.of(context).languageCode,
                ))
            .where('fecha',
                isLessThanOrEqualTo: dateTimeFormat(
                  'yyyy-MM-dd',
                  _model.datePicked2,
                  locale: FFLocalizations.of(context).languageCode,
                ))
            .orderBy('fecha', descending: true),
      ),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: _C.bg,
            body: _spinner(),
          );
        }

        final abonos = snapshot.data!;
        final total = functions.listaTotal(
          abonos.map((e) => e.cantidad).toList(),
        );

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: _C.bg,
            appBar: AppBar(
              backgroundColor: _C.surface,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_rounded, color: _C.tp),
                onPressed: () => context.safePop(),
              ),
              title: Text('Historial de Abonos', style: _syne(18, FontWeight.w700, _C.tp)),
              centerTitle: true,
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(1),
                child: Container(height: 1, color: _C.border),
              ),
            ),
            body: SafeArea(
              top: true,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Stat Cards ─────────────────────────
                    _buildStatsRow(abonos, total),
                    const SizedBox(height: 24),

                    // ── Filtro fechas ──────────────────────
                    _buildFiltroFechas(),
                    const SizedBox(height: 24),

                    // ── Tabla / Lista ──────────────────────
                    if (abonos.isEmpty)
                      _emptyState()
                    else ...[
                      _tableHead(),
                      _buildLista(abonos),
                      const SizedBox(height: 16),
                      _buildTotalFooter(total),
                    ],

                    const SizedBox(height: 48),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // ══════════════════════════════════════
  // STAT CARDS
  // ══════════════════════════════════════
  Widget _buildStatsRow(List<AbonosRecord> abonos, num total) {
    return Row(children: [
      Expanded(
        child: _statCard(
          label: 'Total Abonos',
          value: formatNumber(total, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
          icon: Icons.account_balance_wallet_rounded,
          accent: _C.amber,
          dim: _C.amberDim,
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: _statCard(
          label: 'Registros',
          value: abonos.length.toString(),
          icon: Icons.receipt_long_rounded,
          accent: _C.blue,
          dim: _C.blueDim,
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: _statCard(
          label: 'Promedio',
          value: abonos.isEmpty
              ? '0'
              : formatNumber(total / abonos.length, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
          icon: Icons.bar_chart_rounded,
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
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _C.border),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(label.toUpperCase(), style: _dm(8, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.9)),
          Icon(icon, color: accent.withOpacity(0.35), size: 16),
        ]),
        const SizedBox(height: 6),
        Text(value, style: _syne(16, FontWeight.w800, accent)),
      ]),
    );
  }

  // ══════════════════════════════════════
  // FILTRO DE FECHAS
  // ══════════════════════════════════════
  Widget _buildFiltroFechas() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _C.border),
        boxShadow: [
          BoxShadow(color: _C.amber.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Cabecera
        Row(children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(color: _C.amberDim, borderRadius: BorderRadius.circular(9)),
            child: const Icon(Icons.date_range_rounded, color: _C.amber, size: 18),
          ),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Filtrar por fechas', style: _syne(14, FontWeight.w700, _C.tp)),
            Text('Selecciona el rango a consultar', style: _dm(11, FontWeight.w400, _C.tm)),
          ]),
        ]),
        const SizedBox(height: 16),
        Divider(height: 1, color: _C.border2),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(child: _dateBtn(isInicio: true)),
          const SizedBox(width: 12),
          if (_model.datePicked1 != null) Expanded(child: _dateBtn(isInicio: false)),
        ]),
      ]),
    );
  }

  Widget _dateBtn({required bool isInicio}) {
    final fecha = isInicio ? _model.datePicked1 : _model.datePicked2;
    final label = isInicio ? 'Fecha Inicial' : 'Fecha Final';

    return GestureDetector(
      onTap: () => _pickDate(isInicio: isInicio),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: _C.surface2,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: fecha != null ? _C.amber.withOpacity(0.4) : _C.border2,
          ),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label.toUpperCase(), style: _dm(8, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.8)),
          const SizedBox(height: 6),
          Row(children: [
            Icon(Icons.calendar_month_rounded, color: fecha != null ? _C.amber : _C.ts, size: 16),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                fecha != null ? dateTimeFormat('yMMMd', fecha, locale: FFLocalizations.of(context).languageCode) : 'Seleccionar…',
                style: _dm(13, FontWeight.w500, fecha != null ? _C.tp : _C.ts),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ]),
        ]),
      ),
    );
  }

  // ══════════════════════════════════════
  // CABECERA DE TABLA
  // ══════════════════════════════════════
  Widget _tableHead() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: const BoxDecoration(
        color: _C.surface2,
        borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
        border: Border(
          top: BorderSide(color: _C.border),
          left: BorderSide(color: _C.border),
          right: BorderSide(color: _C.border),
        ),
      ),
      child: Row(children: [
        Expanded(flex: 3, child: _headTxt('Nombre')),
        Expanded(flex: 2, child: _headTxt('WhatsApp')),
        Expanded(flex: 2, child: _headTxt('Cantidad')),
        Expanded(flex: 2, child: _headTxt('Fecha')),
      ]),
    );
  }

  Widget _headTxt(String t) => Text(
        t.toUpperCase(),
        style: _dm(9, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.8),
      );

  // ══════════════════════════════════════
  // LISTA DE ABONOS
  // ══════════════════════════════════════
  Widget _buildLista(List<AbonosRecord> abonos) {
    return Column(
      children: abonos.asMap().entries.map((entry) {
        final isLast = entry.key == abonos.length - 1;
        return _abonoRow(entry.value, entry.key, isLast);
      }).toList(),
    );
  }

  Widget _abonoRow(AbonosRecord abono, int i, bool isLast) {
    return Container(
      decoration: BoxDecoration(
        color: _C.surface,
        border: Border(
          left: const BorderSide(color: _C.border),
          right: const BorderSide(color: _C.border),
          bottom: const BorderSide(color: _C.border),
        ),
        borderRadius: isLast ? const BorderRadius.vertical(bottom: Radius.circular(10)) : BorderRadius.zero,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(children: [
          // Acento de color
          Container(
            width: 3,
            height: 34,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: _C.amber.withOpacity(0.5),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Nombre
          Expanded(
            flex: 3,
            child: Row(children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: _C.amberDim,
                  shape: BoxShape.circle,
                  border: Border.all(color: _C.amber.withOpacity(0.3), width: 1.5),
                ),
                child: Center(
                  child: Text(
                    abono.nombre.isNotEmpty ? abono.nombre[0].toUpperCase() : '?',
                    style: _dm(13, FontWeight.w700, _C.amber),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  abono.nombre,
                  style: _dm(13, FontWeight.w500, _C.tp),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ]),
          ),

          // WhatsApp
          Expanded(
            flex: 2,
            child: Row(children: [
              const Icon(Icons.phone_android_rounded, color: _C.waGreen, size: 13),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  valueOrDefault<String>(abono.whasapp.toString(), '—'),
                  style: _dm(12, FontWeight.w400, _C.ts),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ]),
          ),

          // Cantidad
          Expanded(
            flex: 2,
            child: Text(
              formatNumber(abono.cantidad, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
              style: _syne(13, FontWeight.w700, _C.green),
            ),
          ),

          // Fecha
          Expanded(
            flex: 2,
            child: Text(
              abono.fecha,
              style: _dm(11, FontWeight.w400, _C.ts),
            ),
          ),
        ]),
      ),
    );
  }

  // ══════════════════════════════════════
  // FOOTER TOTAL
  // ══════════════════════════════════════
  Widget _buildTotalFooter(num total) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _C.amber.withOpacity(0.25)),
        boxShadow: [
          BoxShadow(color: _C.amber.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, 4)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: _C.amberDim,
                borderRadius: BorderRadius.circular(9),
              ),
              child: const Icon(Icons.account_balance_wallet_rounded, color: _C.amber, size: 18),
            ),
            const SizedBox(width: 12),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('TOTAL RECAUDADO', style: _dm(9, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.9)),
              const SizedBox(height: 2),
              Text('Suma del período seleccionado', style: _dm(11, FontWeight.w400, _C.tm)),
            ]),
          ]),
          Text(
            formatNumber(total, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
            style: _syne(20, FontWeight.w800, _C.amber),
          ),
        ],
      ),
    );
  }

  // ══════════════════════════════════════
  // ESTADO VACÍO
  // ══════════════════════════════════════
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
          const Icon(Icons.receipt_long_rounded, size: 48, color: _C.tm),
          const SizedBox(height: 14),
          Text('Sin abonos en este rango', style: _syne(15, FontWeight.w700, _C.ts)),
          const SizedBox(height: 6),
          Text('Selecciona un rango de fechas diferente', style: _dm(13, FontWeight.w400, _C.tm), textAlign: TextAlign.center),
        ]),
      ),
    );
  }
}
