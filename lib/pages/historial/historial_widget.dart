import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'historial_model.dart';
export 'historial_model.dart';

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

class HistorialWidget extends StatefulWidget {
  const HistorialWidget({super.key});

  static String routeName = 'historial';
  static String routePath = 'historial';

  @override
  State<HistorialWidget> createState() => _HistorialWidgetState();
}

class _HistorialWidgetState extends State<HistorialWidget> {
  late HistorialModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HistorialModel());
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  // ── helpers tipográficos ───────────────────────────────
  TextStyle _syne(double size, FontWeight w, Color c) => GoogleFonts.syne(fontSize: size, fontWeight: w, color: c, letterSpacing: -0.3);

  TextStyle _dm(double size, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: size, fontWeight: w, color: c);

  // ── spinner ────────────────────────────────────────────
  Widget _spinner({double size = 36}) => Center(child: SpinKitRotatingPlain(color: _C.amber, size: size));

  // ── date picker unificado ──────────────────────────────
  Future<void> _pickDate({required bool isInicio}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: getCurrentTimestamp,
      firstDate: isInicio ? DateTime(1900) : (getCurrentTimestamp),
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
          title: Text('Historial', style: _syne(20, FontWeight.w700, _C.tp)),
          centerTitle: true,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Container(height: 1, color: _C.border),
          ),
        ),
        body: SafeArea(
          top: true,
          child: StreamBuilder<List<PedidoRecord>>(
            stream: queryPedidoRecord(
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
              if (!snapshot.hasData) return _spinner();
              final pedidos = snapshot.data!;

              // total de deudas para el stat card
              final totalDeuda = functions.listaTotal(
                pedidos.map((e) => valueOrDefault<int>(e.deuda, 0)).toList(),
              );

              return SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _topBar(pedidos, totalDeuda),
                    const SizedBox(height: 24),
                    _filtroFechas(),
                    const SizedBox(height: 24),
                    if (pedidos.isEmpty) _emptyState() else _listaPedidos(pedidos),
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

  // ── top bar ────────────────────────────────────────────
  Widget _topBar(List<PedidoRecord> pedidos, num totalDeuda) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('HISTORIAL', style: _syne(26, FontWeight.w800, _C.tp).copyWith(letterSpacing: 1.2)),
            const SizedBox(height: 4),
            Text('Registro de pedidos por fecha', style: _dm(13, FontWeight.w400, _C.tm)),
          ]),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: _C.amberDim,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: _C.amber.withOpacity(0.35)),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.history_rounded, color: _C.amber, size: 14),
              const SizedBox(width: 6),
              Text('${pedidos.length} pedidos', style: _dm(12, FontWeight.w600, _C.amber)),
            ]),
          ),
        ],
      ),
      const SizedBox(height: 16),
      // stat cards
      Row(children: [
        Expanded(
          child: _statCard(
            label: 'Total Deuda',
            value: formatNumber(totalDeuda, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
            icon: Icons.account_balance_wallet_rounded,
            accent: _C.red,
            dim: _C.redDim,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: _statCard(
            label: 'Pedidos',
            value: pedidos.length.toString(),
            icon: Icons.receipt_long_rounded,
            accent: _C.blue,
            dim: _C.blueDim,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: _statCard(
            label: 'Pagados',
            value: pedidos.where((e) => e.monto == 0).length.toString(),
            icon: Icons.task_alt_rounded,
            accent: _C.green,
            dim: _C.greenDim,
          ),
        ),
      ]),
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
        Text(value, style: _syne(18, FontWeight.w800, accent)),
      ]),
    );
  }

  // ── filtro de fechas ───────────────────────────────────
  Widget _filtroFechas() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _C.border),
        boxShadow: [
          BoxShadow(
            color: _C.amber.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: _C.amberDim,
              borderRadius: BorderRadius.circular(9),
            ),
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
            Text(
              fecha != null ? dateTimeFormat('yMMMd', fecha, locale: FFLocalizations.of(context).languageCode) : 'Seleccionar…',
              style: _dm(13, FontWeight.w500, fecha != null ? _C.tp : _C.ts),
            ),
          ]),
        ]),
      ),
    );
  }

  // ── lista de pedidos ───────────────────────────────────
  Widget _listaPedidos(List<PedidoRecord> pedidos) {
    return Column(
      children: pedidos.asMap().entries.map((entry) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: StreamBuilder<ClientesRecord>(
            stream: ClientesRecord.getDocument(entry.value.crerador!),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return _spinner(size: 24);
              return _pedidoCard(entry.value, snapshot.data!);
            },
          ),
        );
      }).toList(),
    );
  }

  Widget _pedidoCard(PedidoRecord pedido, ClientesRecord cliente) {
    final pagado = pedido.monto == 0;
    final nombreCompleto = functions.mayusculas(
      '${cliente.nombre}-${cliente.apellido}',
    );

    return GestureDetector(
      onTap: () => context.pushNamed(
        CrearPedidoWidget.routeName,
        queryParameters: {
          'ref': serializeParam(
            cliente.reference,
            ParamType.DocumentReference,
          ),
        }.withoutNulls,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: _C.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _C.border),
          boxShadow: [
            BoxShadow(
              color: (pagado ? _C.green : _C.red).withOpacity(0.06),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(children: [
          // ── cabecera de la card ──
          Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: _C.border)),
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
                      border: Border.all(color: _C.amber.withOpacity(0.3)),
                    ),
                    child: const Icon(Icons.person_rounded, color: _C.amber, size: 18),
                  ),
                  const SizedBox(width: 10),
                  Text(nombreCompleto ?? '', style: _syne(13, FontWeight.w700, _C.tp)),
                ]),
                _estadoBadge(pagado),
              ],
            ),
          ),

          // ── productos ──
          Padding(
            padding: const EdgeInsets.all(12),
            child: _headerTabla(),
          ),
          ...pedido.productoselec.asMap().entries.map((e) {
            final isLast = e.key == pedido.productoselec.length - 1;
            return StreamBuilder<ProductoClientesRecord>(
              stream: ProductoClientesRecord.getDocument(e.value),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Padding(
                    padding: const EdgeInsets.all(8),
                    child: _spinner(size: 16),
                  );
                }
                return _productoRow(snapshot.data!, e.key, isLast);
              },
            );
          }),

          // ── footer totales ──
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: _C.border)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total del pedido', style: _dm(12, FontWeight.w500, _C.ts)),
                Row(children: [
                  Text(
                    formatNumber(pedido.monto, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
                    style: _syne(15, FontWeight.w800, pagado ? _C.green : _C.red),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    pagado ? Icons.task_alt_rounded : Icons.pending_actions_rounded,
                    color: pagado ? _C.green : _C.red,
                    size: 16,
                  ),
                ]),
              ],
            ),
          ),
        ]),
      ),
    );
  }

  Widget _estadoBadge(bool pagado) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: pagado ? _C.greenDim : _C.redDim,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: (pagado ? _C.green : _C.red).withOpacity(0.3),
        ),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(
          pagado ? Icons.check_circle_rounded : Icons.pending_actions_rounded,
          color: pagado ? _C.green : _C.red,
          size: 12,
        ),
        const SizedBox(width: 4),
        Text(
          pagado ? 'Pagado' : 'Pendiente',
          style: _dm(10, FontWeight.w600, pagado ? _C.green : _C.red),
        ),
      ]),
    );
  }

  Widget _headerTabla() {
    return Row(children: [
      Expanded(flex: 3, child: _colHead('Producto')),
      Expanded(flex: 1, child: _colHead('Cant.')),
      Expanded(flex: 2, child: _colHead('Precio')),
      Expanded(flex: 2, child: _colHead('Fecha')),
    ]);
  }

  Widget _colHead(String t) => Text(
        t.toUpperCase(),
        style: _dm(8, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.8),
      );

  Widget _productoRow(ProductoClientesRecord prod, int i, bool isLast) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: i % 2 == 0 ? _C.surface : _C.surface2,
        border: isLast ? null : const Border(bottom: BorderSide(color: _C.border)),
      ),
      child: Row(children: [
        Expanded(
          flex: 3,
          child: Row(children: [
            Container(
              width: 5,
              height: 5,
              margin: const EdgeInsets.only(right: 8),
              decoration: const BoxDecoration(color: _C.amber, shape: BoxShape.circle),
            ),
            Expanded(
              child: Text(
                prod.nombre,
                style: _dm(12, FontWeight.w500, _C.tp),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ]),
        ),
        Expanded(
          flex: 1,
          child: Text(prod.cantidad.toString(), style: _dm(12, FontWeight.w400, _C.ts)),
        ),
        Expanded(
          flex: 2,
          child: Text(
            formatNumber(prod.precio, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
            style: _syne(12, FontWeight.w700, _C.green),
          ),
        ),
        Expanded(
          flex: 2,
          child: Text(
            dateTimeFormat('yMMMd', prod.fecha!, locale: FFLocalizations.of(context).languageCode),
            style: _dm(11, FontWeight.w400, _C.ts),
          ),
        ),
      ]),
    );
  }

  // ── estado vacío ───────────────────────────────────────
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
          const Icon(Icons.history_rounded, size: 52, color: _C.tm),
          const SizedBox(height: 14),
          Text('Sin pedidos en este rango', style: _syne(16, FontWeight.w700, _C.ts)),
          const SizedBox(height: 6),
          Text('Selecciona un rango de fechas diferente', style: _dm(13, FontWeight.w400, _C.tm), textAlign: TextAlign.center),
        ]),
      ),
    );
  }
}
