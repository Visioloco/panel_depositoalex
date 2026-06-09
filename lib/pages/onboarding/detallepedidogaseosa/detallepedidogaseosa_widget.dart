import '/backend/backend.dart';
import '/components/abonoalpedido/abonoalpedido_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/pages/gaseosaanadir/gaseosaanadir_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'detallepedidogaseosa_model.dart';
export 'detallepedidogaseosa_model.dart';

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

class DetallepedidogaseosaWidget extends StatefulWidget {
  const DetallepedidogaseosaWidget({
    super.key,
    this.pedidoref,
    required this.refuser,
  });

  final DocumentReference? pedidoref;
  final DocumentReference? refuser;

  static String routeName = 'detallepedidogaseosa';
  static String routePath = 'detallepedidogaseosa';

  @override
  State<DetallepedidogaseosaWidget> createState() => _DetallepedidogaseosaWidgetState();
}

class _DetallepedidogaseosaWidgetState extends State<DetallepedidogaseosaWidget> {
  late DetallepedidogaseosaModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DetallepedidogaseosaModel());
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

  // ── abrir dialog ───────────────────────────────────────
  Future<void> _openDialog(Widget child) async {
    await showDialog(
      context: context,
      builder: (ctx) => Dialog(
        elevation: 0,
        insetPadding: EdgeInsets.zero,
        backgroundColor: Colors.transparent,
        child: GestureDetector(
          onTap: () {
            FocusScope.of(ctx).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: child,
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
        appBar: AppBar(
          backgroundColor: _C.surface,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded, color: _C.tp),
            onPressed: () => context.safePop(),
          ),
          title: Text('Detalle Pedido', style: _syne(20, FontWeight.w700, _C.tp)),
          centerTitle: true,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Container(height: 1, color: _C.border),
          ),
        ),
        body: SafeArea(
          top: true,
          child: StreamBuilder<PedidoRecord>(
            stream: PedidoRecord.getDocument(widget.pedidoref!),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return _spinner();
              final pedido = snapshot.data!;

              return SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _topBar(pedido),
                    const SizedBox(height: 20),
                    _resumenCard(pedido),
                    const SizedBox(height: 20),
                    _tablaHeader(),
                    const SizedBox(height: 8),
                    _listaProductos(pedido),
                    const SizedBox(height: 20),
                    _totalesRow(pedido),
                    const SizedBox(height: 24),
                    _botonLiquidar(),
                    const SizedBox(height: 40),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // ── top bar con código y estado ────────────────────────
  Widget _topBar(PedidoRecord pedido) {
    final pagado = pedido.monto == 0;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
            'DETALLE',
            style: _syne(26, FontWeight.w800, _C.tp).copyWith(letterSpacing: 1.2),
          ),
          const SizedBox(height: 4),
          Text('Pedido #${pedido.codigo}', style: _dm(13, FontWeight.w400, _C.tm)),
        ]),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: pagado ? _C.greenDim : _C.redDim,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: (pagado ? _C.green : _C.red).withOpacity(0.35),
            ),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(
              pagado ? Icons.check_circle_rounded : Icons.pending_actions_rounded,
              color: pagado ? _C.green : _C.red,
              size: 14,
            ),
            const SizedBox(width: 6),
            Text(
              pagado ? 'Pagado' : 'Pendiente',
              style: _dm(12, FontWeight.w600, pagado ? _C.green : _C.red),
            ),
          ]),
        ),
      ],
    );
  }

  // ── card resumen del pedido ────────────────────────────
  Widget _resumenCard(PedidoRecord pedido) {
    return StreamBuilder<ClientesRecord>(
      stream: ClientesRecord.getDocument(widget.refuser!),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return _spinner(size: 24);
        final cliente = snapshot.data!;

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _C.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _C.border),
            boxShadow: [
              BoxShadow(
                color: _C.amber.withOpacity(0.05),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: _C.amberDim,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _C.amber.withOpacity(0.3)),
              ),
              child: const Icon(Icons.person_rounded, color: _C.amber, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(cliente.nombre, style: _syne(15, FontWeight.w700, _C.tp)),
                const SizedBox(height: 2),
                Text(
                  'Tel: ${cliente.whatsaap}',
                  style: _dm(12, FontWeight.w400, _C.ts),
                ),
              ]),
            ),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text('SALDO', style: _dm(9, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.9)),
              const SizedBox(height: 4),
              Text(
                formatNumber(
                  pedido.monto,
                  formatType: FormatType.decimal,
                  decimalType: DecimalType.periodDecimal,
                ),
                style: _syne(18, FontWeight.w800, pedido.monto == 0 ? _C.green : _C.red),
              ),
            ]),
          ]),
        );
      },
    );
  }

  // ── encabezado de la tabla ─────────────────────────────
  Widget _tablaHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: _C.surface2,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
        border: Border.all(color: _C.border),
      ),
      child: Row(children: [
        Expanded(flex: 3, child: _colHead('Producto')),
        Expanded(flex: 1, child: _colHead('Cant.')),
        Expanded(flex: 2, child: _colHead('Precio')),
        Expanded(flex: 2, child: _colHead('Fecha')),
        SizedBox(width: 36, child: _colHead('')),
      ]),
    );
  }

  Widget _colHead(String t) => Text(
        t.toUpperCase(),
        style: _dm(9, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.8),
      );

  // ── lista de productos ─────────────────────────────────
  Widget _listaProductos(PedidoRecord pedido) {
    final refs = pedido.productoselec;

    return Container(
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(12)),
        border: Border(
          left: BorderSide(color: _C.border),
          right: BorderSide(color: _C.border),
          bottom: BorderSide(color: _C.border),
        ),
      ),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: refs.length,
        itemBuilder: (context, i) {
          final isLast = i == refs.length - 1;
          return StreamBuilder<ProductoClientesRecord>(
            stream: ProductoClientesRecord.getDocument(refs[i]),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: _spinner(size: 20),
                );
              }
              final prod = snapshot.data!;
              return _productoRow(prod, i, isLast);
            },
          );
        },
      ),
    );
  }

  Widget _productoRow(ProductoClientesRecord prod, int i, bool isLast) {
    return Container(
      decoration: BoxDecoration(
        color: i % 2 == 0 ? _C.surface : _C.surface2,
        borderRadius: isLast ? const BorderRadius.vertical(bottom: Radius.circular(12)) : BorderRadius.zero,
        border: isLast ? null : const Border(bottom: BorderSide(color: _C.border)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
              child: Text(
                valueOrDefault<String>(prod.nombre, 'm').maybeHandleOverflow(maxChars: 20),
                style: _dm(13, FontWeight.w500, _C.tp),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ]),
        ),
        // cantidad
        Expanded(
          flex: 1,
          child: Text(
            valueOrDefault<String>(prod.cantidad.toString(), '0'),
            style: _dm(13, FontWeight.w400, _C.ts),
          ),
        ),
        // precio
        Expanded(
          flex: 2,
          child: Text(
            valueOrDefault<String>(
              formatNumber(
                prod.precio,
                formatType: FormatType.decimal,
                decimalType: DecimalType.periodDecimal,
              ),
              '0',
            ),
            style: _syne(13, FontWeight.w700, _C.green),
          ),
        ),
        // fecha
        Expanded(
          flex: 2,
          child: Text(
            dateTimeFormat(
              'yMMMd',
              prod.fecha!,
              locale: FFLocalizations.of(context).languageCode,
            ),
            style: _dm(11, FontWeight.w400, _C.ts),
          ),
        ),
        // botón editar — abre GaseosaanadirWidget (funcionalidad original)
        StreamBuilder<ClientesRecord>(
          stream: ClientesRecord.getDocument(widget.refuser!),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return const SizedBox(width: 36);
            final cliente = snapshot.data!;
            return _iconBtn(
              icon: Icons.edit_rounded,
              color: _C.blue,
              dim: _C.blueDim,
              onTap: () => _openDialog(GaseosaanadirWidget(
                nombrecliente: cliente.nombre,
                whasap: cliente.whatsaap,
                refcliente: widget.refuser!,
                producto: prod.reference,
                pedidoref: widget.pedidoref,
              )),
            );
          },
        ),
      ]),
    );
  }

  // ── fila de totales ────────────────────────────────────
  Widget _totalesRow(PedidoRecord pedido) {
    final pagado = pedido.monto == 0;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _C.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Total que se debe:', style: _dm(13, FontWeight.w600, _C.ts)),
          Row(children: [
            Text(
              formatNumber(
                pedido.monto,
                formatType: FormatType.decimal,
                decimalType: DecimalType.periodDecimal,
              ),
              style: _syne(16, FontWeight.w800, pagado ? _C.green : _C.red),
            ),
            const SizedBox(width: 10),
            Container(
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
                  pagado ? Icons.task_alt_rounded : Icons.pending_actions_rounded,
                  color: pagado ? _C.green : _C.red,
                  size: 13,
                ),
                const SizedBox(width: 4),
                Text(
                  pagado ? 'Pagado' : 'Pendiente',
                  style: _dm(11, FontWeight.w600, pagado ? _C.green : _C.red),
                ),
              ]),
            ),
          ]),
        ],
      ),
    );
  }

  // ── botón liquidar ─────────────────────────────────────
  Widget _botonLiquidar() {
    return StreamBuilder<ClientesRecord>(
      stream: ClientesRecord.getDocument(widget.refuser!),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return _spinner(size: 28);
        final cliente = snapshot.data!;

        return SizedBox(
          width: double.infinity,
          height: 50,
          child: GestureDetector(
            onTap: () => _openDialog(AbonoalpedidoWidget(
              nombre: cliente.nombre,
              numero: cliente.whatsaap,
              refpedido: widget.pedidoref,
            )),
            child: Container(
              decoration: BoxDecoration(
                color: _C.amber,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: _C.amber.withOpacity(0.3),
                    blurRadius: 14,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.price_check_rounded, color: Colors.black, size: 20),
                  const SizedBox(width: 10),
                  Text('Liquidar Pedido', style: _dm(15, FontWeight.w700, Colors.black)),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ── icon button ────────────────────────────────────────
  Widget _iconBtn({
    required IconData icon,
    required Color color,
    required Color dim,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: dim,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Center(child: Icon(icon, size: 14, color: color)),
      ),
    );
  }
}
