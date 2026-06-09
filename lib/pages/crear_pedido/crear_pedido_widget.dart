import '/backend/backend.dart';
import '/components/abono/abono_widget.dart';
import '/components/abonoalpedido/abonoalpedido_widget.dart';
import '/components/pregunta/pregunta_widget.dart';
import '/components/side_bar_nav/side_bar_nav_widget.dart';
import '/flutter_flow/flutter_flow_button_tabbar.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'crear_pedido_model.dart';
export 'crear_pedido_model.dart';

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
  static const tp = Color(0xFFF1F0F5);
  static const ts = Color(0xFF8B8A9B);
  static const tm = Color(0xFF555468);
}

// ══════════════════════════════════════════════════════════
// OVERLAY DE GENERACIÓN DE PDF
// ══════════════════════════════════════════════════════════

enum _PdfType { ticket, bodega }

Future<T> _showPdfOverlay<T>(
  BuildContext context, {
  required _PdfType type,
  required Future<T> Function() task,
}) async {
  showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withOpacity(0.65),
    builder: (_) => _PdfGenerandoDialog(type: type),
  );

  try {
    final result = await task();
    if (Navigator.of(context, rootNavigator: true).canPop()) {
      Navigator.of(context, rootNavigator: true).pop();
    }
    return result;
  } catch (e) {
    if (Navigator.of(context, rootNavigator: true).canPop()) {
      Navigator.of(context, rootNavigator: true).pop();
    }
    rethrow;
  }
}

class _PdfGenerandoDialog extends StatefulWidget {
  const _PdfGenerandoDialog({required this.type});
  final _PdfType type;

  @override
  State<_PdfGenerandoDialog> createState() => _PdfGenerandoDialogState();
}

class _PdfGenerandoDialogState extends State<_PdfGenerandoDialog> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fadeAnim;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 350));
    _fadeAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _scaleAnim = Tween<double>(begin: 0.88, end: 1.0).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutBack));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  TextStyle _syne(double s, FontWeight w, Color c) => GoogleFonts.syne(fontSize: s, fontWeight: w, color: c, letterSpacing: -0.3);

  TextStyle _dm(double s, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: s, fontWeight: w, color: c);

  @override
  Widget build(BuildContext context) {
    final isTicket = widget.type == _PdfType.ticket;
    final accent = isTicket ? _C.amber : _C.blue;
    final accentDim = isTicket ? _C.amberDim : const Color(0x1A6366F1);
    final icon = isTicket ? Icons.receipt_long_rounded : Icons.inventory_2_rounded;
    final label = isTicket ? 'Generando Ticket' : 'Generando Bodega';
    final sublabel = isTicket ? 'Preparando factura en PDF…' : 'Consolidando datos de bodega…';
    final emoji = isTicket ? '🖨️' : '📦';

    return FadeTransition(
      opacity: _fadeAnim,
      child: ScaleTransition(
        scale: _scaleAnim,
        child: Dialog(
          elevation: 0,
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 80),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
            decoration: BoxDecoration(
              color: _C.surface2,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: accent.withOpacity(0.25)),
              boxShadow: [
                BoxShadow(
                  color: accent.withOpacity(0.15),
                  blurRadius: 40,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _PulsingIcon(accent: accent, accentDim: accentDim, icon: icon),
                const SizedBox(height: 24),
                Text(
                  '$emoji  $label',
                  style: _syne(18, FontWeight.w700, _C.tp),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  sublabel,
                  style: _dm(13, FontWeight.w400, _C.ts),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 28),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    backgroundColor: _C.surface3,
                    color: accent,
                    minHeight: 4,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Por favor espera, esto puede tomar unos segundos.',
                  style: _dm(11, FontWeight.w400, _C.tm),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PulsingIcon extends StatefulWidget {
  const _PulsingIcon({
    required this.accent,
    required this.accentDim,
    required this.icon,
  });
  final Color accent;
  final Color accentDim;
  final IconData icon;

  @override
  State<_PulsingIcon> createState() => _PulsingIconState();
}

class _PulsingIconState extends State<_PulsingIcon> with SingleTickerProviderStateMixin {
  late AnimationController _c;
  late Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _pulse = Tween<double>(begin: 0.85, end: 1.0).animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pulse,
      builder: (_, __) => Transform.scale(
        scale: _pulse.value,
        child: Container(
          width: 68,
          height: 68,
          decoration: BoxDecoration(
            color: widget.accentDim,
            shape: BoxShape.circle,
            border: Border.all(color: widget.accent.withOpacity(0.35 * _pulse.value + 0.1)),
            boxShadow: [
              BoxShadow(
                color: widget.accent.withOpacity(0.25 * _pulse.value),
                blurRadius: 24,
              ),
            ],
          ),
          child: Icon(widget.icon, color: widget.accent, size: 30),
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
// WIDGET PRINCIPAL
// ════════════════════════════════════════════════════════════

class CrearPedidoWidget extends StatefulWidget {
  const CrearPedidoWidget({super.key, required this.ref});
  final DocumentReference? ref;
  static String routeName = 'CrearPedido';
  static String routePath = 'crearPedido';

  @override
  State<CrearPedidoWidget> createState() => _CrearPedidoWidgetState();
}

class _CrearPedidoWidgetState extends State<CrearPedidoWidget> with TickerProviderStateMixin {
  late CrearPedidoModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  final Map<String, bool> _loading = {};
  bool _isLoading(String id, String accion) => _loading['${id}_$accion'] == true;
  void _setLoading(String id, String accion, bool val) {
    if (mounted) safeSetState(() => _loading['${id}_$accion'] = val);
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CrearPedidoModel());
    _model.tabBarController = TabController(vsync: this, length: 2)..addListener(() => safeSetState(() {}));
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  TextStyle _syne(double size, FontWeight w, Color c) => GoogleFonts.syne(fontSize: size, fontWeight: w, color: c, letterSpacing: -0.3);

  TextStyle _dm(double size, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: size, fontWeight: w, color: c);

  void _toast(String msg, {bool success = true}) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Row(children: [
        Icon(
          success ? Icons.check_circle_rounded : Icons.error_rounded,
          color: success ? _C.green : _C.red,
          size: 18,
        ),
        const SizedBox(width: 10),
        Text(msg, style: _dm(13, FontWeight.w500, _C.tp)),
      ]),
      backgroundColor: _C.surface3,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: (success ? _C.green : _C.red).withOpacity(0.4)),
      ),
      margin: const EdgeInsets.all(20),
      duration: const Duration(milliseconds: 3000),
    ));
  }

  Widget _spinner() => Center(
        child: SizedBox(
          width: 48,
          height: 48,
          child: SpinKitRotatingPlain(color: _C.amber, size: 48),
        ),
      );

  Widget _statCard(
    String label,
    String value,
    String sub,
    IconData icon,
    Color accent,
    Color dim,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _C.border),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(label.toUpperCase(), style: _dm(10, FontWeight.w500, _C.tm).copyWith(letterSpacing: 0.8)),
          Icon(icon, color: accent.withOpacity(0.25), size: 22),
        ]),
        const SizedBox(height: 8),
        Text(value, style: _syne(22, FontWeight.w800, accent)),
        const SizedBox(height: 4),
        Text(sub, style: _dm(11, FontWeight.w400, _C.tm)),
      ]),
    );
  }

  Widget _btn(String label, Color bg, Color fg, {VoidCallback? onTap, Color? border}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 32,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: border ?? _C.border),
        ),
        alignment: Alignment.center,
        child: Text(label, style: _dm(11, FontWeight.w600, fg)),
      ),
    );
  }

  Widget _statusBadge(bool paid) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: paid ? _C.greenDim : _C.redDim,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: paid ? _C.green.withOpacity(0.25) : _C.red.withOpacity(0.25)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 5, height: 5, decoration: BoxDecoration(color: paid ? _C.green : _C.red, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(paid ? 'Pagado' : 'Pendiente', style: _dm(11, FontWeight.w600, paid ? _C.green : _C.red)),
      ]),
    );
  }

  Widget _tableHead() => Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: _C.surface2,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
          border: const Border(
            top: BorderSide(color: _C.border),
            left: BorderSide(color: _C.border),
            right: BorderSide(color: _C.border),
          ),
        ),
        child: Row(children: [
          Expanded(flex: 3, child: _headTxt('Producto')),
          Expanded(flex: 2, child: _headTxt('Cantidad')),
          Expanded(flex: 2, child: _headTxt('Precio')),
          Expanded(flex: 2, child: _headTxt('Fecha')),
        ]),
      );

  Widget _headTxt(String t) => Text(t.toUpperCase(), style: _dm(10, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.8));

  // ════════════════════════════════════════════════════════
  // BUILD PRINCIPAL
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
        body: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            wrapWithModel(
              model: _model.sideBarNavModel,
              updateCallback: () => safeSetState(() {}),
              child: SideBarNavWidget(),
            ),
            Expanded(
              child: Column(children: [
                Container(
                  height: 64,
                  decoration: const BoxDecoration(
                    color: _C.surface,
                    border: Border(bottom: BorderSide(color: _C.border)),
                  ),
                  child: TabBar(
                    controller: _model.tabBarController,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    labelPadding: const EdgeInsets.symmetric(horizontal: 28),
                    isScrollable: true,
                    indicatorColor: _C.amber,
                    indicatorWeight: 3,
                    dividerColor: Colors.transparent,
                    labelStyle: _syne(15, FontWeight.w700, _C.amber),
                    unselectedLabelStyle: _syne(15, FontWeight.w600, _C.tm),
                    tabs: [
                      Tab(
                        height: 64,
                        child: Row(children: [
                          const Text('🍷 ', style: TextStyle(fontSize: 18)),
                          const Text('Alcohol'),
                          const SizedBox(width: 10),
                          StreamBuilder<List<PedidoRecord>>(
                            stream: queryPedidoRecord(
                              queryBuilder: (q) => q.where('crerador', isEqualTo: widget.ref).where('categoria', isEqualTo: 'ALCOHOL'),
                              limit: 30,
                            ),
                            builder: (_, snap) {
                              final count = snap.hasData ? snap.data!.length : 0;
                              return _tabBadge(count, _model.tabBarController?.index == 0);
                            },
                          ),
                        ]),
                      ),
                      Tab(
                        height: 64,
                        child: Row(children: [
                          const Text('🥤 ', style: TextStyle(fontSize: 18)),
                          const Text('Gaseosa'),
                          const SizedBox(width: 10),
                          StreamBuilder<List<PedidoRecord>>(
                            stream: queryPedidoRecord(
                              queryBuilder: (q) => q.where('crerador', isEqualTo: widget.ref).where('categoria', isEqualTo: 'GASEOSA'),
                              limit: 30,
                            ),
                            builder: (_, snap) {
                              final count = snap.hasData ? snap.data!.length : 0;
                              return _tabBadge(count, _model.tabBarController?.index == 1);
                            },
                          ),
                        ]),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    controller: _model.tabBarController,
                    children: [
                      _buildTab('ALCOHOL'),
                      _buildTab('GASEOSA'),
                    ],
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabBadge(int count, bool active) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
        decoration: BoxDecoration(
          color: active ? _C.amber : _C.amberDim,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text('$count', style: _dm(11, FontWeight.w700, active ? Colors.black : _C.amber)),
      );

  // ════════════════════════════════════════════════════════
  // TAB
  // ════════════════════════════════════════════════════════
  Widget _buildTab(String categoria) {
    return StreamBuilder<List<PedidoRecord>>(
      stream: queryPedidoRecord(
        queryBuilder: (q) =>
            q.where('crerador', isEqualTo: widget.ref).where('categoria', isEqualTo: categoria).orderBy('fechaa', descending: true),
        limit: 30,
      ),
      builder: (context, snapPedidos) {
        if (!snapPedidos.hasData) return _spinner();
        final pedidos = snapPedidos.data!;

        return StreamBuilder<ClientesRecord>(
          stream: ClientesRecord.getDocument(widget.ref!),
          builder: (context, snapCliente) {
            if (!snapCliente.hasData) return _spinner();
            final cliente = snapCliente.data!;

            final totalAbono = functions.listaTotal(pedidos.map((e) => e.abono).toList()).toDouble();
            final totalDeuda = functions.listaTotal(pedidos.map((e) => valueOrDefault<int>(e.deuda, 0)).toList()).toDouble();
            final pct = (totalAbono + totalDeuda) > 0 ? ((totalAbono / (totalAbono + totalDeuda)) * 100).round() : 0;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _clienteHeader(cliente, pedidos, categoria),
                  const SizedBox(height: 24),
                  Row(children: [
                    Expanded(
                        child: _statCard(
                            'Total Pedidos', '${pedidos.length}', '$categoria activos', Icons.receipt_long_rounded, _C.amber, _C.amberDim)),
                    const SizedBox(width: 14),
                    Expanded(
                        child: _statCard(
                            'Pagos / Abonos',
                            formatNumber(totalAbono, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
                            'Total recibido',
                            Icons.payments_rounded,
                            _C.green,
                            _C.greenDim)),
                    const SizedBox(width: 14),
                    Expanded(
                        child: _statCard(
                            'Por Pagar',
                            formatNumber(totalDeuda, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
                            'Saldo pendiente',
                            Icons.pending_actions_rounded,
                            _C.red,
                            _C.redDim)),
                    const SizedBox(width: 14),
                    Expanded(
                        child: _statCard(
                            '% Pagado', '$pct%', 'Del total facturado', Icons.pie_chart_rounded, _C.blue, const Color(0x1A6366F1))),
                  ]),
                  const SizedBox(height: 28),
                  Text('Pedidos de $categoria', style: _syne(16, FontWeight.w700, _C.tp)),
                  const SizedBox(height: 4),
                  Text('Ordenados por fecha más reciente', style: _dm(12, FontWeight.w400, _C.tm)),
                  const SizedBox(height: 14),
                  _tableHead(),
                  _buildPedidosList(cliente, categoria),
                  const SizedBox(height: 40),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _clienteHeader(ClientesRecord cliente, List<PedidoRecord> pedidos, String categoria) {
    final initials =
        ((cliente.nombre ?? '?').isNotEmpty ? cliente.nombre![0] : '?') + ((cliente.apellido ?? '').isNotEmpty ? cliente.apellido![0] : '');

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _C.border),
        boxShadow: [BoxShadow(color: _C.amber.withOpacity(0.08), blurRadius: 24, offset: const Offset(0, 4))],
      ),
      child: Row(children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [_C.amber, Color(0xFFE08B10)], begin: Alignment.topLeft, end: Alignment.bottomRight),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [BoxShadow(color: _C.amber.withOpacity(0.35), blurRadius: 14, offset: const Offset(0, 4))],
          ),
          child: Center(child: Text(initials.toUpperCase(), style: _syne(16, FontWeight.w800, Colors.black))),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('${cliente.nombre ?? ''} ${cliente.apellido ?? ''}', style: _syne(18, FontWeight.w700, _C.tp)),
            const SizedBox(height: 4),
            Row(children: [
              const Icon(Icons.phone_rounded, color: _C.tm, size: 13),
              const SizedBox(width: 5),
              Text('${cliente.whatsaap ?? ''}', style: _dm(13, FontWeight.w400, _C.tm)),
            ]),
          ]),
        ),
        _proBtn(
          label: '📱  App Móvil',
          bg: _C.greenDim,
          fg: _C.green,
          borderColor: _C.green.withOpacity(0.25),
          onTap: () async {
            final ok = await _confirmDialog('Enviar Datos', '¿Desea enviar datos de la app móvil?');
            if (ok) {
              await launchURL(
                'https://wa.me/57${cliente.whatsaap}?text=Hola%20*${cliente.nombre}*,%0A%0AEstos%20son%20tus%20datos%20de%20acceso:%0A%0A*📧%20Correo:*%20${cliente.whatsaap}@depositoalex.com%0A*🔑%20Clave:*%20${cliente.whatsaap}%0A%0A---%0A%F0%9F%93%B2%20*DESCARGA%20LA%20APP:*%0A%0A*Android:*%20https://play.google.com/store/apps/details?id=com.mycompany.despositoalexoy%0A%0A*iOS%20/%20Web:*%20https://deposito-alex.web.app',
              );
            }
          },
        ),
        const SizedBox(width: 10),
        StreamBuilder<List<BodegaRecord>>(
          key: ValueKey('bodega_header_$categoria'),
          stream: queryBodegaRecord(
            queryBuilder: (q) => q.where('refcliente', isEqualTo: widget.ref).where('categoria', isEqualTo: categoria),
          ),
          builder: (_, snap) {
            final bodegas = snap.data ?? [];
            return _proBtn(
              label: '＋  Crear Pedido',
              bg: _C.amber,
              fg: Colors.black,
              isAmber: true,
              onTap: () async {
                await showModalBottomSheet(
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  enableDrag: false,
                  context: context,
                  builder: (ctx) => GestureDetector(
                    onTap: () => FocusScope.of(ctx).unfocus(),
                    child: Padding(
                      padding: MediaQuery.viewInsetsOf(ctx),
                      child: SizedBox(
                        height: 450,
                        child: PreguntaWidget(
                          refcliente: cliente.reference,
                          bodegaref: bodegas.map((e) => e.reference).toList(),
                          nombre: cliente.nombre,
                          numero: cliente.whatsaap,
                          idonsignal: cliente.onesignalId,
                        ),
                      ),
                    ),
                  ),
                ).then((_) => safeSetState(() {}));
              },
            );
          },
        ),
      ]),
    );
  }

  Widget _proBtn({
    required String label,
    required Color bg,
    required Color fg,
    Color? borderColor,
    bool isAmber = false,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(10),
          border: borderColor != null ? Border.all(color: borderColor) : null,
          boxShadow: isAmber ? [BoxShadow(color: _C.amber.withOpacity(0.35), blurRadius: 14, offset: const Offset(0, 4))] : null,
        ),
        child: Text(label, style: _dm(12, FontWeight.w600, fg)),
      ),
    );
  }

  Widget _buildPedidosList(ClientesRecord cliente, String categoria) {
    return StreamBuilder<List<PedidoRecord>>(
      stream: queryPedidoRecord(
        queryBuilder: (q) =>
            q.where('crerador', isEqualTo: widget.ref).where('categoria', isEqualTo: categoria).orderBy('fechaa', descending: true),
      ),
      builder: (context, snap) {
        if (!snap.hasData) return _spinner();
        final list = snap.data!;
        if (list.isEmpty) {
          return Container(
            padding: const EdgeInsets.all(40),
            decoration: const BoxDecoration(
              color: _C.surface,
              border: Border(
                left: BorderSide(color: _C.border),
                right: BorderSide(color: _C.border),
                bottom: BorderSide(color: _C.border),
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
            ),
            child: Center(
              child: Text('No hay pedidos aún', style: _dm(13, FontWeight.w400, _C.tm)),
            ),
          );
        }
        return Column(
          children: list.asMap().entries.map((entry) {
            final isLast = entry.key == list.length - 1;
            return _pedidoCard(entry.value, cliente, categoria, isLast);
          }).toList(),
        );
      },
    );
  }

  Widget _pedidoCard(PedidoRecord pedido, ClientesRecord cliente, String categoria, bool isLast) {
    final isPaid = (pedido.monto ?? 0) == 0;
    final accentDot = categoria == 'ALCOHOL' ? _C.amber : _C.blue;

    return Container(
      decoration: BoxDecoration(
        color: _C.surface,
        border: const Border(
          left: BorderSide(color: _C.border),
          right: BorderSide(color: _C.border),
          bottom: BorderSide(color: _C.border),
        ),
        borderRadius: isLast ? const BorderRadius.vertical(bottom: Radius.circular(10)) : BorderRadius.zero,
      ),
      child: Column(children: [
        // ── productos ──────────────────────────────
        Padding(
          padding: const EdgeInsets.all(8),
          child: Builder(builder: (ctx) {
            final refs = pedido.productoselec.toList();
            return ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: refs.length,
              itemBuilder: (_, i) {
                return StreamBuilder<ProductoClientesRecord>(
                  stream: ProductoClientesRecord.getDocument(refs[i]),
                  builder: (_, snapProd) {
                    if (!snapProd.hasData) return _spinner();
                    final prod = snapProd.data!;
                    return Container(
                      margin: const EdgeInsets.only(top: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: _C.surface2,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: accentDot.withOpacity(0.2)),
                      ),
                      child: Row(children: [
                        Container(
                            width: 6,
                            height: 6,
                            margin: const EdgeInsets.only(right: 10),
                            decoration: BoxDecoration(color: accentDot, shape: BoxShape.circle)),
                        Expanded(
                          flex: 3,
                          child: Text(
                            (prod.nombre ?? 'm').maybeHandleOverflow(maxChars: 22),
                            style: _dm(13, FontWeight.w500, _C.tp),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text('${prod.cantidad ?? 0} unds', style: _dm(13, FontWeight.w400, _C.ts)),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            formatNumber(prod.precio, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
                            style: _dm(13, FontWeight.w400, _C.ts),
                          ),
                        ),
                        Text(
                          prod.fecha != null ? dateTimeFormat('yMMMd', prod.fecha!, locale: FFLocalizations.of(context).languageCode) : '',
                          style: _dm(11, FontWeight.w400, _C.tm),
                        ),
                      ]),
                    );
                  },
                );
              },
            );
          }),
        ),

        // ── barra inferior del pedido ───────────────
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: const BoxDecoration(
            color: _C.surface2,
            border: Border(top: BorderSide(color: _C.border)),
          ),
          child: Row(children: [
            Text('PEDIDO #${pedido.codigo ?? 0}',
                style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w700, color: _C.tm, letterSpacing: 0.8)),
            const SizedBox(width: 16),
            Text('Deuda: ', style: _dm(12, FontWeight.w500, _C.tm)),
            Text(
              formatNumber(pedido.monto, formatType: FormatType.decimal, decimalType: DecimalType.periodDecimal),
              style: _syne(14, FontWeight.w800, isPaid ? _C.green : _C.amber),
            ),

            const Spacer(),

            // ── acciones ───────────────────────────
            Wrap(spacing: 6, runSpacing: 6, children: [
              // ✅ FIX: AMBAS categorías usan AbonoalpedidoWidget
              if (!isPaid)
                _btn(
                  'Abono',
                  _C.amber,
                  Colors.black,
                  onTap: () async {
                    await showDialog(
                      context: context,
                      builder: (_) => Dialog(
                        elevation: 0,
                        insetPadding: EdgeInsets.zero,
                        backgroundColor: Colors.transparent,
                        child: AbonoalpedidoWidget(
                          refpedido: pedido.reference,
                          nombre: cliente.nombre,
                          numero: cliente.whatsaap,
                          cantidad: 0.0,
                          precio: 0.0,
                        ),
                      ),
                    );
                  },
                ),
              if (!isPaid)
                StreamBuilder<List<PedidoRecord>>(
                  stream: queryPedidoRecord(
                    queryBuilder: (q) =>
                        q.where('crerador', isEqualTo: widget.ref).where('monto', isNotEqualTo: 0).where('categoria', isEqualTo: categoria),
                  ),
                  builder: (_, sc) {
                    if (!sc.hasData) return const SizedBox.shrink();
                    final refs = sc.data!.map((e) => e.reference).toList();
                    return _btn('Liquidar', _C.surface3, _C.ts, onTap: () async {
                      if (categoria == 'ALCOHOL') {
                        _model.listaproduuct = await actions.consolidarPedidosYCrearNuevoALCOHOL(refs, widget.ref!);
                        context.pushNamed(
                          DetallepedidoWidget.routeName,
                          queryParameters: {
                            'pedidoref': serializeParam(_model.listaproduuct, ParamType.DocumentReference),
                            'refuser': serializeParam(widget.ref, ParamType.DocumentReference),
                          }.withoutNulls,
                        );
                      } else {
                        _model.listaproduuctT = await actions.consolidarPedidosYCrearNuevoGASEOSA(refs, widget.ref!);
                        context.pushNamed(
                          DetallepedidogaseosaWidget.routeName,
                          queryParameters: {
                            'refuser': serializeParam(widget.ref, ParamType.DocumentReference),
                            'pedidoref': serializeParam(_model.listaproduuctT, ParamType.DocumentReference),
                          }.withoutNulls,
                        );
                      }
                      safeSetState(() {});
                    });
                  },
                ),

              // ── WhatsApp ──────────────────────────
              GestureDetector(
                onTap: _isLoading(pedido.reference.id, 'whatsapp')
                    ? null
                    : () async {
                        final ok = await _confirmDialog('FACTURA', '¿Enviar factura a WhatsApp?');
                        if (!ok) return;
                        _setLoading(pedido.reference.id, 'whatsapp', true);
                        try {
                          final link = await actions.generarFacturaDesdeReferencias(
                            pedido.productoselec.toList(),
                            cliente.nombre ?? '',
                            (cliente.whatsaap ?? '').toString(),
                            (pedido.codigo ?? 0).toString(),
                          );
                          if (link != null && link.isNotEmpty) await launchURL(link);
                        } finally {
                          _setLoading(pedido.reference.id, 'whatsapp', false);
                        }
                      },
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: const Color(0x1A25D366),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0x3325D366)),
                  ),
                  child: Center(
                    child: _isLoading(pedido.reference.id, 'whatsapp')
                        ? const SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF25D366)),
                          )
                        : const FaIcon(FontAwesomeIcons.whatsapp, color: Color(0xFF25D366), size: 16),
                  ),
                ),
              ),

              // ── 🖨️ Ticket ─────────────────────────
              _btnLoading(
                label: '🖨️ Ticket',
                loading: _isLoading(pedido.reference.id, 'ticket'),
                onTap: () async {
                  final ok = await _confirmDialog('FACTURA', '¿Generar factura en Ticket?');
                  if (!ok) return;
                  _setLoading(pedido.reference.id, 'ticket', true);
                  try {
                    await _showPdfOverlay(
                      context,
                      type: _PdfType.ticket,
                      task: () async {
                        final despachar = await _confirmDialog('Despachar', '¿El pedido se va a despachar?');
                        if (despachar) {
                          await pedido.reference.update(createPedidoRecordData(estado: true));
                        }
                        await actions.generarTiquePDFDesdeReferencias(
                          pedido.productoselec.toList(),
                          cliente.nombre ?? '',
                          'https://i.ibb.co/jZ1LT6Rq/logoal.png',
                        );
                      },
                    );
                    _toast('PDF generado correctamente ✓');
                  } catch (_) {
                    _toast('Error al generar el PDF', success: false);
                  } finally {
                    _setLoading(pedido.reference.id, 'ticket', false);
                  }
                },
              ),

              // ── 📦 Bodega ─────────────────────────
              _btnLoading(
                label: '📦 Bodega',
                loading: _isLoading(pedido.reference.id, 'bodega'),
                onTap: () async {
                  final ok = await _confirmDialog('Bodega', '¿Generar info de bodega en Ticket?');
                  if (!ok) return;
                  _setLoading(pedido.reference.id, 'bodega', true);
                  try {
                    await _showPdfOverlay(
                      context,
                      type: _PdfType.bodega,
                      task: () async {
                        final bodegas = await queryBodegaRecordOnce(
                          queryBuilder: (q) => q.where('refcliente', isEqualTo: widget.ref).where('categoria', isEqualTo: categoria),
                        );
                        await actions.generarTiquePDFDesdeReferenciasCopy(
                          bodegas.map((e) => e.reference).toList(),
                          cliente.nombre ?? '',
                          'https://i.ibb.co/jZ1LT6Rq/logoal.png',
                        );
                      },
                    );
                    _toast('PDF generado correctamente ✓');
                  } catch (_) {
                    _toast('Error al generar el PDF', success: false);
                  } finally {
                    _setLoading(pedido.reference.id, 'bodega', false);
                  }
                },
              ),

              _statusBadge(isPaid),
            ]),

            Container(
              width: 1,
              height: 28,
              margin: const EdgeInsets.symmetric(horizontal: 12),
              color: _C.border2,
            ),

            // ── eliminar ───────────────────────────
            GestureDetector(
              onTap: () async {
                final ok = await _confirmDialog('Eliminar', '¿Desea eliminar el pedido?');
                if (ok) await pedido.reference.delete();
              },
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: _C.redDim,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: _C.red.withOpacity(0.25)),
                ),
                child: const Center(
                  child: Icon(Icons.delete_rounded, color: _C.red, size: 16),
                ),
              ),
            ),
          ]),
        ),
      ]),
    );
  }

  Widget _btnLoading({
    required String label,
    required bool loading,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: loading ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 32,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: loading ? _C.surface2 : _C.surface3,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: _C.border),
        ),
        alignment: Alignment.center,
        child: loading
            ? Row(mainAxisSize: MainAxisSize.min, children: [
                SizedBox(
                  width: 12,
                  height: 12,
                  child: CircularProgressIndicator(strokeWidth: 1.8, color: _C.amber),
                ),
                const SizedBox(width: 6),
                Text('Generando…', style: _dm(11, FontWeight.w500, _C.ts)),
              ])
            : Text(label, style: _dm(11, FontWeight.w600, _C.ts)),
      ),
    );
  }

  Future<bool> _confirmDialog(String title, String content) async {
    return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: _C.surface2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: _C.border),
            ),
            title: Text(title, style: _syne(16, FontWeight.w700, _C.tp)),
            content: Text(content, style: _dm(14, FontWeight.w400, _C.ts)),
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
}
