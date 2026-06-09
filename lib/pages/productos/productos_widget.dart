import '/backend/backend.dart';
import '/components/actualizar_producto/actualizar_producto_widget.dart';
import '/components/crear_producto/crear_producto_widget.dart';
import '/components/side_bar_nav/side_bar_nav_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:text_search/text_search.dart';
import 'productos_model.dart';
export 'productos_model.dart';

// ══════════════════════════════════════
// PALETA UNIFICADA — idéntica a CrearPedido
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

class ProductosWidget extends StatefulWidget {
  const ProductosWidget({super.key});

  static String routeName = 'Productos';
  static String routePath = 'productos';

  @override
  State<ProductosWidget> createState() => _ProductosWidgetState();
}

class _ProductosWidgetState extends State<ProductosWidget> {
  late ProductosModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  // Categoría seleccionada (null = todas)
  String? _selectedCategoria;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProductosModel());
    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  // ── Helpers tipográficos ──────────────────────────────────
  TextStyle _syne(double size, FontWeight w, Color c) => GoogleFonts.syne(fontSize: size, fontWeight: w, color: c, letterSpacing: -0.3);

  TextStyle _dm(double size, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: size, fontWeight: w, color: c);

  // ── Snackbar ─────────────────────────────────────────────
  void _toast(String msg, {bool error = false}) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: _dm(13, FontWeight.w500, _C.tp)),
      backgroundColor: error ? _C.redDim : _C.surface3,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: error ? _C.red.withOpacity(0.4) : const Color(0x4DF5A623)),
      ),
      margin: const EdgeInsets.all(20),
      duration: const Duration(milliseconds: 3500),
    ));
  }

  // ── Spinner ───────────────────────────────────────────────
  Widget _spinner() => Center(
        child: SizedBox(
          width: 48,
          height: 48,
          child: SpinKitRotatingPlain(color: _C.amber, size: 48),
        ),
      );

  // ── Confirmación ──────────────────────────────────────────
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
                child: Text('Sí', style: _dm(13, FontWeight.w600, _C.red)),
              ),
            ],
          ),
        ) ??
        false;
  }

  // ── Botón pro (header) ────────────────────────────────────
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

  // ── Badge de estado (Disponible / Agotado) ────────────────
  Widget _statusBadge(bool disponible) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: disponible ? _C.greenDim : _C.redDim,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: disponible ? _C.green.withOpacity(0.25) : _C.red.withOpacity(0.25),
          ),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(
              color: disponible ? _C.green : _C.red,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            disponible ? 'Disponible' : 'Agotado',
            style: _dm(11, FontWeight.w600, disponible ? _C.green : _C.red),
          ),
        ]),
      );

  // ── Encabezado de tabla ────────────────────────────────────
  Widget _tableHead() => Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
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
          Expanded(flex: 2, child: _headTxt('Precio')),
          Expanded(flex: 2, child: _headTxt('P. Venta')),
          Expanded(flex: 1, child: _headTxt('Cant.')),
          Expanded(flex: 2, child: _headTxt('Estado')),
          const SizedBox(width: 72), // espacio para acciones
        ]),
      );

  Widget _headTxt(String t) => Text(t.toUpperCase(), style: _dm(10, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.8));

  // ════════════════════════════════════════════════════════
  // BUILD PRINCIPAL
  // El sidebar es completamente estático — nunca entra
  // en ningún StreamBuilder ni context.watch.
  // context.watch<FFAppState>() vive SOLO dentro de
  // _buildBody() para que los cambios de búsqueda/categoría
  // no reconstruyan el Scaffold completo.
  // ════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    // ⚠️  NO llamar context.watch aquí — causaría rebuilds
    //     del sidebar cada vez que cambia FFAppState.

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
            // ── SIDEBAR — aislado con RepaintBoundary: su árbol de
            //    render nunca se vuelve a pintar por cambios externos.
            if (responsiveVisibility(context: context, phone: false, tablet: false))
              RepaintBoundary(
                child: wrapWithModel(
                  model: _model.sideBarNavModel,
                  updateCallback: () => safeSetState(() {}),
                  child: SideBarNavWidget(sesion: 1),
                ),
              ),

            // ── CONTENIDO — toda la reactividad queda aquí adentro ──
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTopBar(),
                  Expanded(child: _buildBody()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Top Bar (título + acciones) ───────────────────────────
  Widget _buildTopBar() => Container(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
        decoration: const BoxDecoration(
          color: _C.surface,
          border: Border(bottom: BorderSide(color: _C.border)),
        ),
        child: Row(children: [
          // Título
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('PRODUCTOS', style: _syne(22, FontWeight.w800, _C.tp)),
            const SizedBox(height: 3),
            Text('Inventario en tiempo real', style: _dm(12, FontWeight.w400, _C.tm)),
          ]),
          const Spacer(),
          // Botón Historial
          _proBtn(
            label: '📋  Historial',
            bg: _C.surface3,
            fg: _C.ts,
            borderColor: _C.border2,
            onTap: () => context.pushNamed(HistorialProductosWidget.routeName),
          ),
          const SizedBox(width: 12),
          // Botón Agregar
          _proBtn(
            label: '＋  Agregar Producto',
            bg: _C.amber,
            fg: Colors.black,
            isAmber: true,
            onTap: () async {
              await showDialog(
                context: context,
                builder: (dialogContext) => Dialog(
                  elevation: 0,
                  insetPadding: EdgeInsets.zero,
                  backgroundColor: Colors.transparent,
                  alignment: AlignmentDirectional(0, 0).resolve(Directionality.of(context)),
                  child: GestureDetector(
                    onTap: () {
                      FocusScope.of(dialogContext).unfocus();
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    child: CrearProductoWidget(),
                  ),
                ),
              );
            },
          ),
        ]),
      );

  // ── Cuerpo: buscador + filtros + lista ────────────────────
  // context.watch vive aquí → solo reconstruye esta subtree, jamás toca el sidebar.
  Widget _buildBody() {
    final appState = context.watch<FFAppState>();
    return StreamBuilder<List<ProductosRecord>>(
      stream: queryProductosRecord(
        queryBuilder: (q) {
          var query = q.where('historial', isEqualTo: 1.0);
          if (_selectedCategoria != null) {
            query = query.where('categoria', isEqualTo: _selectedCategoria);
          }
          return query.orderBy('fechaa', descending: true);
        },
      ),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return _spinner();

        final allProducts = snapshot.data!;
        final displayList = appState.BUSQUEDA1 ? _model.simpleSearchResults : allProducts;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Stats cards ─────────────────────────────
              _buildStatsRow(allProducts),
              const SizedBox(height: 24),

              // ── Buscador + chips ──────────────────────────
              _buildSearchAndFilter(),
              const SizedBox(height: 20),

              // ── Tabla ────────────────────────────────────
              Text(
                appState.BUSQUEDA1
                    ? '${displayList.length} resultado(s) encontrado(s)'
                    : 'Lista de Productos · ${allProducts.length} registros',
                style: _dm(12, FontWeight.w400, _C.tm),
              ),
              const SizedBox(height: 10),
              _tableHead(),
              _buildProductList(displayList),
              const SizedBox(height: 40),
            ],
          ),
        );
      },
    );
  }

  // ── Tarjetas de estadísticas ──────────────────────────────
  Widget _buildStatsRow(List<ProductosRecord> products) {
    final total = products.length;
    final disponibles = products.where((p) => p.cantidad >= 1).length;
    final agotados = products.where((p) => p.cantidad < 1).length;

    return Row(children: [
      Expanded(child: _statCard('Total Productos', '$total', 'En catálogo activo', Icons.inventory_2_rounded, _C.amber, _C.amberDim)),
      const SizedBox(width: 14),
      Expanded(child: _statCard('Disponibles', '$disponibles', 'Con stock > 0', Icons.check_circle_rounded, _C.green, _C.greenDim)),
      const SizedBox(width: 14),
      Expanded(child: _statCard('Agotados', '$agotados', 'Sin stock disponible', Icons.warning_amber_rounded, _C.red, _C.redDim)),
    ]);
  }

  Widget _statCard(String label, String value, String sub, IconData icon, Color accent, Color dim) {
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
        Text(value, style: _syne(24, FontWeight.w800, accent)),
        const SizedBox(height: 4),
        Text(sub, style: _dm(11, FontWeight.w400, _C.tm)),
      ]),
    );
  }

  // ── Buscador + chips de categoría ────────────────────────
  Widget _buildSearchAndFilter() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      // Search bar
      Container(
        decoration: BoxDecoration(
          color: _C.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: _C.border2),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          child: Row(children: [
            Icon(Icons.search_rounded, color: _C.tm, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: TextFormField(
                controller: _model.textController,
                focusNode: _model.textFieldFocusNode,
                onChanged: (_) => EasyDebounce.debounce(
                  '_model.textController',
                  const Duration(milliseconds: 600),
                  () async {
                    await queryProductosRecordOnce()
                        .then((records) => _model.simpleSearchResults = TextSearch(
                              records.map((r) => TextSearchItem.fromTerms(r, [r.nombre])).toList(),
                            ).search(_model.textController.text).map((r) => r.object).toList())
                        .onError((_, __) => _model.simpleSearchResults = [])
                        .whenComplete(() => safeSetState(() {}));
                    FFAppState().BUSQUEDA1 = true;
                    safeSetState(() {});
                  },
                ),
                style: _dm(14, FontWeight.w400, _C.tp),
                decoration: InputDecoration(
                  isDense: true,
                  hintText: 'Buscar producto por nombre…',
                  hintStyle: _dm(14, FontWeight.w400, _C.tm),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  fillColor: Colors.transparent,
                  filled: true,
                ),
              ),
            ),
            if (FFAppState().BUSQUEDA1)
              GestureDetector(
                onTap: () {
                  safeSetState(() => _model.textController?.clear());
                  FFAppState().BUSQUEDA1 = false;
                  safeSetState(() {});
                },
                child: Icon(Icons.close_rounded, color: _C.ts, size: 18),
              ),
          ]),
        ),
      ),

      const SizedBox(height: 14),

      // Chips de categoría
      StreamBuilder<List<CategoriaRecord>>(
        stream: queryCategoriaRecord(),
        builder: (context, snap) {
          if (!snap.hasData) return const SizedBox.shrink();
          final categorias = snap.data!;

          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: [
              // Chip "Todas"
              _categoriaChip(null, 'Todas'),
              const SizedBox(width: 8),
              ...categorias.map((cat) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: _categoriaChip(cat.nombre, cat.nombre),
                  )),
            ]),
          );
        },
      ),
    ]);
  }

  Widget _categoriaChip(String? value, String label) {
    final isSelected = _selectedCategoria == value;
    return GestureDetector(
      onTap: () => safeSetState(() => _selectedCategoria = isSelected ? null : value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? _C.amber : _C.surface2,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? _C.amber : const Color(0x30FFFFFF),
          ),
          boxShadow: isSelected ? [BoxShadow(color: _C.amber.withOpacity(0.25), blurRadius: 10, offset: const Offset(0, 2))] : null,
        ),
        child: Text(
          label,
          style: _dm(12, FontWeight.w600, isSelected ? Colors.black : _C.ts),
        ),
      ),
    );
  }

  // ── Lista de productos ────────────────────────────────────
  Widget _buildProductList(List<ProductosRecord> items) {
    if (items.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(48),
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
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.inventory_2_outlined, color: _C.tm, size: 40),
            const SizedBox(height: 12),
            Text('Sin productos para mostrar', style: _dm(14, FontWeight.w400, _C.tm)),
          ]),
        ),
      );
    }

    return Column(
      children: items.asMap().entries.map((entry) {
        final isLast = entry.key == items.length - 1;
        return _productoCard(entry.value, isLast);
      }).toList(),
    );
  }

  Widget _productoCard(ProductosRecord producto, bool isLast) {
    final disponible = producto.cantidad >= 1;

    return GestureDetector(
      onTap: () async {
        await showModalBottomSheet(
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          enableDrag: false,
          context: context,
          builder: (ctx) => GestureDetector(
            onTap: () {
              FocusScope.of(ctx).unfocus();
              FocusManager.instance.primaryFocus?.unfocus();
            },
            child: Padding(
              padding: MediaQuery.viewInsetsOf(ctx),
              child: SizedBox(
                height: 500,
                child: ActualizarProductoWidget(ref: producto.reference),
              ),
            ),
          ),
        ).then((_) => safeSetState(() {}));
      },
      child: Container(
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
            // Acento de color según disponibilidad
            Container(
              width: 3,
              height: 36,
              margin: const EdgeInsets.only(right: 14),
              decoration: BoxDecoration(
                color: disponible ? _C.green : _C.red,
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Nombre
            Expanded(
              flex: 3,
              child: AutoSizeText(
                producto.nombre.maybeHandleOverflow(maxChars: 30, replacement: '…'),
                style: _dm(14, FontWeight.w500, _C.tp),
                maxLines: 1,
              ),
            ),

            // Precio costo (solo desktop)
            if (responsiveVisibility(context: context, phone: false, tablet: false))
              Expanded(
                flex: 2,
                child: Text(
                  formatNumber(producto.precio, formatType: FormatType.decimal, decimalType: DecimalType.automatic, currency: '\$'),
                  style: _dm(13, FontWeight.w400, _C.ts),
                ),
              ),

            // Precio venta (solo desktop)
            if (responsiveVisibility(context: context, phone: false, tablet: false))
              Expanded(
                flex: 2,
                child: Text(
                  formatNumber(producto.preciocliente, formatType: FormatType.decimal, decimalType: DecimalType.automatic, currency: '\$'),
                  style: _syne(14, FontWeight.w700, _C.amber),
                ),
              ),

            // Cantidad (oculto en móvil)
            if (responsiveVisibility(context: context, phone: false))
              Expanded(
                flex: 1,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _C.surface3,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: _C.border),
                  ),
                  child: Text(
                    '${producto.cantidad}',
                    textAlign: TextAlign.center,
                    style: _dm(13, FontWeight.w600, _C.tp),
                  ),
                ),
              ),

            // Badge estado
            Expanded(flex: 2, child: _statusBadge(disponible)),

            // Acciones
            const SizedBox(width: 8),
            Row(children: [
              // Editar (tap en la fila lo abre, pero este icono lo hace explícito)
              _iconBtn(
                icon: Icons.edit_rounded,
                color: _C.blue,
                dim: const Color(0x1A6366F1),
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
                          height: 500,
                          child: ActualizarProductoWidget(ref: producto.reference),
                        ),
                      ),
                    ),
                  ).then((_) => safeSetState(() {}));
                },
              ),
              const SizedBox(width: 6),
              // Eliminar
              _iconBtn(
                icon: Icons.delete_rounded,
                color: _C.red,
                dim: _C.redDim,
                onTap: () async {
                  final ok = await _confirmDialog('Eliminar', '¿Desea eliminar el producto "${producto.nombre}"?');
                  if (ok) {
                    await producto.reference.delete();
                    _toast('Producto eliminado correctamente ✓');
                  }
                },
              ),
            ]),
          ]),
        ),
      ),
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
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: dim,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.25)),
        ),
        child: Center(child: Icon(icon, color: color, size: 15)),
      ),
    );
  }
}
