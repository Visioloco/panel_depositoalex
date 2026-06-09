import 'dart:convert';
import '/backend/backend.dart';
import '/components/side_bar_nav/side_bar_nav_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:text_search/text_search.dart';
import 'crearclientes_model.dart';
export 'crearclientes_model.dart';

const String _kFirebaseApiKey = 'AIzaSyD2bJQ4bWfm92MW1biU4x_Hdb09HJHVtVo';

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

  static const List<Color> avatarBg = [
    Color(0x1FF5A623),
    Color(0x1A6366F1),
    Color(0x1A22C55E),
    Color(0x1AEF4444),
    Color(0x1A06B6D4),
  ];
  static const List<Color> avatarBorder = [
    Color(0x4DF5A623),
    Color(0x4D6366F1),
    Color(0x4D22C55E),
    Color(0x4DEF4444),
    Color(0x4D06B6D4),
  ];
  static const List<Color> avatarText = [
    Color(0xFFF5A623),
    Color(0xFF6366F1),
    Color(0xFF22C55E),
    Color(0xFFEF4444),
    Color(0xFF06B6D4),
  ];
}

class CrearclientesWidget extends StatefulWidget {
  const CrearclientesWidget({super.key});
  static String routeName = 'crearclientes';
  static String routePath = 'crearclientes';
  @override
  State<CrearclientesWidget> createState() => _CrearclientesWidgetState();
}

class _CrearclientesWidgetState extends State<CrearclientesWidget> {
  late CrearclientesModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CrearclientesModel());
    _model.nombreTextController ??= TextEditingController();
    _model.nombreFocusNode ??= FocusNode();
    _model.whassappTextController ??= TextEditingController();
    _model.whassappFocusNode ??= FocusNode();
    _model.textController3 ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();

    // FIX: reset síncrono antes del primer build
    FFAppState().BUSCANDO = false;
    _model.simpleSearchResults = [];

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    // FIX: limpia al salir
    FFAppState().BUSCANDO = false;
    _model.simpleSearchResults = [];
    _model.dispose();
    super.dispose();
  }

  TextStyle _syne(double s, FontWeight w, Color c) => GoogleFonts.syne(fontSize: s, fontWeight: w, color: c, letterSpacing: -0.3);
  TextStyle _dm(double s, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: s, fontWeight: w, color: c);

  void _toast(String msg, {Color accent = _C.amber}) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(
        content: Text(msg, style: _dm(13, FontWeight.w500, _C.tp)),
        backgroundColor: _C.surface3,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: accent.withOpacity(0.3)),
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

  Future<bool> _confirmDialog(String title, String content) async {
    return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: _C.surface2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: _C.border2),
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

  Color _avatarBg(int i) => _C.avatarBg[i % _C.avatarBg.length];
  Color _avatarBorder(int i) => _C.avatarBorder[i % _C.avatarBorder.length];
  Color _avatarText(int i) => _C.avatarText[i % _C.avatarText.length];

  bool _hasLogin(ClientesRecord client) {
    final uid = client.uid;
    return uid != null && uid.trim().isNotEmpty;
  }

  Future<void> _createAuthLogin(ClientesRecord client) async {
    final email = client.correo ?? '';
    final password = client.clave ?? '';

    if (email.isEmpty || password.isEmpty) {
      _toast('Este cliente no tiene correo o clave configurados', accent: _C.red);
      return;
    }

    final ok = await _confirmDialog(
      'Crear Login',
      '¿Deseas crear acceso en la app para ${client.nombre}?\n\nCorreo: $email',
    );
    if (!ok) return;

    _toast('Creando acceso…', accent: _C.amber);

    try {
      final response = await http.post(
        Uri.parse('https://identitytoolkit.googleapis.com/v1/accounts:signUp?key=$_kFirebaseApiKey'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password, 'returnSecureToken': true}),
      );

      final body = jsonDecode(response.body);

      if (response.statusCode != 200) {
        final errorCode = body['error']?['message'] ?? 'ERROR_DESCONOCIDO';
        if (errorCode == 'EMAIL_EXISTS') {
          _toast('Correo ya existe, vinculando…', accent: _C.amber);
          await _linkExistingAuthUser(client, email, password);
          return;
        }
        _toast('Error al crear login: $errorCode', accent: _C.red);
        return;
      }

      final newUid = body['localId'] as String? ?? '';
      if (newUid.isEmpty) {
        _toast('No se pudo obtener el UID', accent: _C.red);
        return;
      }

      await client.reference.update({'uid': newUid, 'admin': false});
      _toast('Login creado correctamente ✓', accent: _C.green);
      safeSetState(() {});
    } catch (e) {
      _toast('Error de conexión: $e', accent: _C.red);
    }
  }

  Future<void> _linkExistingAuthUser(ClientesRecord client, String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('https://identitytoolkit.googleapis.com/v1/accounts:signInWithPassword?key=$_kFirebaseApiKey'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password, 'returnSecureToken': true}),
      );

      final body = jsonDecode(response.body);

      if (response.statusCode != 200) {
        final errorCode = body['error']?['message'] ?? 'ERROR_DESCONOCIDO';
        _toast('No se pudo vincular: $errorCode', accent: _C.red);
        return;
      }

      final existingUid = body['localId'] as String? ?? '';
      if (existingUid.isEmpty) {
        _toast('No se pudo obtener el UID existente', accent: _C.red);
        return;
      }

      await client.reference.update({'uid': existingUid, 'admin': false});
      _toast('Login vinculado correctamente ✓', accent: _C.green);
      safeSetState(() {});
    } catch (e) {
      _toast('Error al vincular: $e', accent: _C.red);
    }
  }

  // FIX: navegación limpia — resetea BUSCANDO ANTES de navegar
  void _irAPedido(DocumentReference ref) {
    FFAppState().BUSCANDO = false;
    _model.simpleSearchResults = [];
    _model.textController3?.clear();
    // Navega en el siguiente frame para que el estado ya esté limpio
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.pushNamed(
        CrearPedidoWidget.routeName,
        queryParameters: {
          'ref': serializeParam(ref, ParamType.DocumentReference),
        }.withoutNulls,
      );
    });
  }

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
            if (responsiveVisibility(context: context, phone: false, tablet: false))
              RepaintBoundary(
                child: wrapWithModel(
                  model: _model.sideBarNavModel,
                  updateCallback: () => safeSetState(() {}),
                  child: SideBarNavWidget(sesion: 2),
                ),
              ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (responsiveVisibility(context: context, tabletLandscape: false, desktop: false)) const SizedBox(height: 44),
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

  Widget _buildTopBar() => Container(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
        decoration: const BoxDecoration(
          color: _C.surface,
          border: Border(bottom: BorderSide(color: _C.border)),
        ),
        child: Row(children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('MIS CLIENTES', style: _syne(22, FontWeight.w800, _C.tp)),
            const SizedBox(height: 3),
            Text('Gestiona tu cartera de clientes', style: _dm(12, FontWeight.w400, _C.tm)),
          ]),
          const Spacer(),
          GestureDetector(
            onTap: () => _showFormDialog(),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: _C.amber,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [BoxShadow(color: _C.amber.withOpacity(0.35), blurRadius: 14, offset: const Offset(0, 4))],
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.person_add_alt_1_rounded, color: Colors.black, size: 16),
                const SizedBox(width: 8),
                Text('Nuevo Cliente', style: _dm(12, FontWeight.w700, Colors.black)),
              ]),
            ),
          ),
        ]),
      );

  Widget _buildBody() {
    final appState = context.watch<FFAppState>();

    return StreamBuilder<List<ClientesRecord>>(
      stream: queryClientesRecord(
        queryBuilder: (q) => q.orderBy('nombre', descending: true),
        limit: 30,
      ),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return _spinner();

        final allClients = snapshot.data!;

        // FIX CRÍTICO: si BUSCANDO=true pero la lista de resultados está vacía
        // (race condition al volver de otra pantalla), usa allClients.
        // Esto evita el RangeError por acceso a índice 0 de lista vacía.
        final List<ClientesRecord> displayList =
            (appState.BUSCANDO && _model.simpleSearchResults.isNotEmpty) ? _model.simpleSearchResults : allClients;

        // Si BUSCANDO=true con lista vacía, corrige el flag silenciosamente
        if (appState.BUSCANDO && _model.simpleSearchResults.isEmpty) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            FFAppState().BUSCANDO = false;
            safeSetState(() {});
          });
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildStatsRow(allClients),
              const SizedBox(height: 24),
              _formCard(),
              const SizedBox(height: 28),
              _buildSearchBar(),
              const SizedBox(height: 12),
              Text(
                appState.BUSCANDO
                    ? '${displayList.length} resultado(s) encontrado(s)'
                    : 'Lista de Clientes · ${allClients.length} registros',
                style: _dm(12, FontWeight.w400, _C.tm),
              ),
              const SizedBox(height: 10),
              _tableHead(),
              _buildClientList(displayList),
              const SizedBox(height: 40),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatsRow(List<ClientesRecord> clients) {
    return Row(children: [
      Expanded(
        child: _statCard('Total Clientes', '${clients.length}', 'Clientes registrados', Icons.people_alt_rounded, _C.amber, _C.amberDim),
      ),
      const SizedBox(width: 14),
      Expanded(
        child: _statCard('Activos', '${clients.length}', 'Todos activos', Icons.check_circle_rounded, _C.green, _C.greenDim),
      ),
      const SizedBox(width: 14),
      Expanded(
        child: _statCard('Crecimiento', '+8%', 'vs mes anterior', Icons.trending_up_rounded, _C.blue, _C.blueDim),
      ),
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

  void _showFormDialog() {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: _formCardContent(onClose: () => Navigator.pop(ctx)),
        ),
      ),
    );
  }

  Widget _formCard() {
    return GestureDetector(
      onTap: _showFormDialog,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _C.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _C.border),
          boxShadow: [BoxShadow(color: _C.amber.withOpacity(0.06), blurRadius: 20, offset: const Offset(0, 4))],
        ),
        child: Row(children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: _C.amberDim, borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.person_add_alt_1_rounded, color: _C.amber, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Registrar nuevo cliente', style: _syne(15, FontWeight.w700, _C.tp)),
              const SizedBox(height: 3),
              Text('Toca para abrir el formulario', style: _dm(12, FontWeight.w400, _C.tm)),
            ]),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(color: _C.amber, borderRadius: BorderRadius.circular(8)),
            child: Text('Agregar', style: _dm(12, FontWeight.w700, Colors.black)),
          ),
        ]),
      ),
    );
  }

  Widget _formCardContent({VoidCallback? onClose}) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _C.border2),
        boxShadow: [BoxShadow(color: _C.amber.withOpacity(0.08), blurRadius: 32, offset: const Offset(0, 8))],
      ),
      child: Form(
        key: _model.formKey,
        autovalidateMode: AutovalidateMode.disabled,
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: _C.amberDim, borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.person_add_alt_1_rounded, color: _C.amber, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Nuevo Cliente', style: _syne(17, FontWeight.w700, _C.tp)),
                Text('Completa los datos', style: _dm(12, FontWeight.w400, _C.tm)),
              ]),
            ),
            if (onClose != null)
              GestureDetector(
                onTap: onClose,
                child: const Icon(Icons.close_rounded, color: _C.ts, size: 20),
              ),
          ]),
          const SizedBox(height: 20),
          Divider(height: 1, color: _C.border2),
          const SizedBox(height: 20),
          _fieldLabel('Nombre Completo'),
          const SizedBox(height: 8),
          TextFormField(
            controller: _model.nombreTextController,
            focusNode: _model.nombreFocusNode,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            style: _dm(14, FontWeight.w400, _C.tp),
            decoration: _inputDeco(hint: 'Ej. Juan Pérez', icon: Icons.person_outline_rounded),
            validator: _model.nombreTextControllerValidator.asValidator(context),
          ),
          const SizedBox(height: 16),
          _fieldLabel('WhatsApp'),
          const SizedBox(height: 8),
          TextFormField(
            controller: _model.whassappTextController,
            focusNode: _model.whassappFocusNode,
            textInputAction: TextInputAction.done,
            keyboardType: TextInputType.phone,
            style: _dm(14, FontWeight.w400, _C.tp),
            decoration: _inputDeco(hint: '+57 300 123 4567', icon: Icons.phone_android_rounded),
            validator: _model.whassappTextControllerValidator.asValidator(context),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: GestureDetector(
              onTap: () async {
                final form = _model.formKey.currentState;
                if (form == null || !form.validate()) return;

                final ok = await _confirmDialog('Registrar Cliente', '¿Deseas registrar este cliente?');
                if (!ok) return;

                _model.mm = await actions.crearUsuarioCompleto(
                  _model.whassappTextController.text,
                  _model.nombreTextController.text,
                  'cliente',
                );
                _model.urldatos = await actions.urlWhatsAppCredenciales(
                  _model.whassappTextController.text,
                );
                await launchURL(_model.urldatos!);
                _toast('Cliente registrado correctamente ✓', accent: _C.green);

                safeSetState(() {
                  _model.nombreTextController?.clear();
                  _model.whassappTextController?.clear();
                });

                if (onClose != null) onClose();

                // FIX: usa _irAPedido en lugar de context.pushNamed directo
                if (_model.mm != null) {
                  _irAPedido(_model.mm!);
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: _C.amber,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [BoxShadow(color: _C.amber.withOpacity(0.35), blurRadius: 14, offset: const Offset(0, 4))],
                ),
                alignment: Alignment.center,
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.add_circle_outline_rounded, color: Colors.black, size: 20),
                  const SizedBox(width: 8),
                  Text('Registrar Cliente', style: _syne(14, FontWeight.w700, Colors.black)),
                ]),
              ),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: _C.border2),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
        child: Row(children: [
          const Icon(Icons.search_rounded, color: _C.tm, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: TextFormField(
              controller: _model.textController3,
              focusNode: _model.textFieldFocusNode,
              onChanged: (_) => EasyDebounce.debounce(
                '_model.textController3',
                const Duration(milliseconds: 600),
                () async {
                  final query = _model.textController3.text.trim();
                  // FIX: si texto vacío, cancela búsqueda
                  if (query.isEmpty) {
                    FFAppState().BUSCANDO = false;
                    _model.simpleSearchResults = [];
                    safeSetState(() {});
                    return;
                  }
                  await queryClientesRecordOnce()
                      .then((records) => _model.simpleSearchResults = TextSearch(
                            records.map((r) => TextSearchItem.fromTerms(r, [r.nombre, r.apellido])).toList(),
                          ).search(query).map((r) => r.object).toList())
                      .onError((_, __) => _model.simpleSearchResults = [])
                      .whenComplete(() => safeSetState(() {}));
                  FFAppState().BUSCANDO = true;
                  safeSetState(() {});
                },
              ),
              style: _dm(14, FontWeight.w400, _C.tp),
              decoration: InputDecoration(
                isDense: true,
                hintText: 'Buscar cliente por nombre…',
                hintStyle: _dm(14, FontWeight.w400, _C.tm),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                fillColor: Colors.transparent,
                filled: true,
              ),
            ),
          ),
          if (FFAppState().BUSCANDO)
            GestureDetector(
              onTap: () {
                safeSetState(() => _model.textController3?.clear());
                _model.simpleSearchResults = [];
                FFAppState().BUSCANDO = false;
                safeSetState(() {});
              },
              child: const Icon(Icons.close_rounded, color: _C.ts, size: 18),
            ),
        ]),
      ),
    );
  }

  Widget _tableHead() {
    final isDesktop = responsiveVisibility(context: context, phone: false, tablet: false);
    return Container(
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
        Expanded(flex: 3, child: _headTxt('Cliente')),
        if (isDesktop) ...[
          Expanded(flex: 2, child: _headTxt('WhatsApp')),
          Expanded(flex: 2, child: _headTxt('Fecha')),
        ],
        Expanded(flex: 2, child: _headTxt('Estado')),
        if (isDesktop) Expanded(flex: 2, child: _headTxt('Login')),
        const SizedBox(width: 110),
      ]),
    );
  }

  Widget _headTxt(String t) => Text(t.toUpperCase(), style: _dm(10, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.8));

  Widget _buildClientList(List<ClientesRecord> items) {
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
            Icon(Icons.people_outline_rounded, color: _C.tm, size: 40),
            const SizedBox(height: 12),
            Text(
              FFAppState().BUSCANDO ? 'Sin resultados para tu búsqueda' : 'Aún no tienes clientes registrados',
              style: _dm(14, FontWeight.w400, _C.tm),
            ),
          ]),
        ),
      );
    }

    return Column(
      children: items.asMap().entries.map((entry) {
        final isLast = entry.key == items.length - 1;
        return _clientRow(entry.value, entry.key, isLast);
      }).toList(),
    );
  }

  Widget _clientRow(ClientesRecord client, int i, bool isLast) {
    final isDesktop = responsiveVisibility(context: context, phone: false, tablet: false);
    final bool loginCreado = _hasLogin(client);

    return GestureDetector(
      // FIX: usa _irAPedido en lugar de context.pushNamed directo
      onTap: () => _irAPedido(client.reference),
      child: Container(
        decoration: BoxDecoration(
          color: _C.surface,
          border: const Border(
            left: BorderSide(color: _C.border),
            right: BorderSide(color: _C.border),
            bottom: BorderSide(color: _C.border),
          ),
          borderRadius: isLast ? const BorderRadius.vertical(bottom: Radius.circular(10)) : BorderRadius.zero,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(children: [
            Container(
              width: 3,
              height: 36,
              margin: const EdgeInsets.only(right: 14),
              decoration: BoxDecoration(
                color: _avatarBorder(i),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Expanded(
              flex: 3,
              child: Row(children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: _avatarBg(i),
                    shape: BoxShape.circle,
                    border: Border.all(color: _avatarBorder(i), width: 1.5),
                  ),
                  child: Center(
                    child: Text(
                      valueOrDefault<String>(functions.iniciales(client.nombre, client.apellido), '?'),
                      style: _dm(12, FontWeight.w700, _avatarText(i)),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    AutoSizeText(
                      () {
                        final n = valueOrDefault<String>(
                          '${functions.mayusculas(client.nombre)} ${functions.mayusculas(client.apellido)}',
                          'Sin nombre',
                        );
                        return n.length > 28 ? '${n.substring(0, 28)}…' : n;
                      }(),
                      style: _dm(14, FontWeight.w500, _C.tp),
                      maxLines: 1,
                    ),
                    if (client.fecha != null)
                      Text(
                        dateTimeFormat('relative', client.fecha!, locale: FFLocalizations.of(context).languageCode),
                        style: _dm(11, FontWeight.w400, _C.tm),
                      ),
                  ]),
                ),
              ]),
            ),
            if (isDesktop)
              Expanded(
                flex: 2,
                child: Row(children: [
                  const Icon(Icons.phone_android_rounded, color: _C.waGreen, size: 14),
                  const SizedBox(width: 6),
                  Text(client.whatsaap.toString(), style: _dm(13, FontWeight.w400, _C.tp)),
                ]),
              ),
            if (isDesktop)
              Expanded(
                flex: 2,
                child: client.fecha != null
                    ? Text(dateTimeFormat('d/M/y', client.fecha!, locale: FFLocalizations.of(context).languageCode),
                        style: _dm(13, FontWeight.w400, _C.ts))
                    : const SizedBox(),
              ),
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: _C.greenDim,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: _C.green.withOpacity(0.25)),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Container(width: 5, height: 5, decoration: const BoxDecoration(color: _C.green, shape: BoxShape.circle)),
                  const SizedBox(width: 5),
                  Text('Activo', style: _dm(11, FontWeight.w600, _C.green)),
                ]),
              ),
            ),
            if (isDesktop)
              Expanded(
                flex: 2,
                child: loginCreado
                    ? Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0x1A6366F1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: _C.blue.withOpacity(0.3)),
                        ),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          const Icon(Icons.lock_open_rounded, color: _C.blue, size: 11),
                          const SizedBox(width: 5),
                          Text('Activo', style: _dm(11, FontWeight.w600, _C.blue)),
                        ]),
                      )
                    : Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: _C.redDim,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: _C.red.withOpacity(0.25)),
                        ),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          const Icon(Icons.lock_outline_rounded, color: _C.red, size: 11),
                          const SizedBox(width: 5),
                          Text('Sin login', style: _dm(11, FontWeight.w600, _C.red)),
                        ]),
                      ),
              ),
            SizedBox(
              width: 110,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (!loginCreado)
                    _iconBtn(
                      icon: Icons.vpn_key_rounded,
                      color: _C.amber,
                      dim: _C.amberDim,
                      tooltip: 'Crear login',
                      onTap: () => _createAuthLogin(client),
                    ),
                  if (loginCreado && !isDesktop)
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: const Color(0x1A6366F1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: _C.blue.withOpacity(0.3)),
                      ),
                      child: const Center(child: Icon(Icons.lock_open_rounded, color: _C.blue, size: 15)),
                    ),
                  if (!loginCreado || !isDesktop) const SizedBox(width: 6),
                  // FIX: usa _irAPedido en lugar de context.pushNamed directo
                  _iconBtn(
                    icon: Icons.arrow_forward_ios_rounded,
                    color: _C.blue,
                    dim: _C.blueDim,
                    tooltip: 'Ver pedidos',
                    onTap: () => _irAPedido(client.reference),
                  ),
                  const SizedBox(width: 6),
                  _iconBtn(
                    icon: Icons.delete_outline_rounded,
                    color: _C.red,
                    dim: _C.redDim,
                    tooltip: 'Eliminar cliente',
                    onTap: () async {
                      final ok = await _confirmDialog('Eliminar Cliente', '¿Deseas eliminar a ${client.nombre}?');
                      if (ok) {
                        await client.reference.delete();
                        _toast('Cliente eliminado ✓', accent: _C.red);
                      }
                    },
                  ),
                ],
              ),
            ),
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
    String tooltip = '',
  }) {
    return Tooltip(
      message: tooltip,
      child: GestureDetector(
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
      ),
    );
  }

  Widget _fieldLabel(String label) => Text(label, style: _dm(12, FontWeight.w600, _C.ts));

  InputDecoration _inputDeco({required String hint, required IconData icon}) => InputDecoration(
        hintText: hint,
        hintStyle: _dm(14, FontWeight.w400, _C.tm),
        prefixIcon: Icon(icon, size: 18, color: _C.amber),
        filled: true,
        fillColor: _C.surface2,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: _C.border2),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: _C.amber.withOpacity(0.5), width: 1.5),
          borderRadius: BorderRadius.circular(10),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: _C.red),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: _C.red, width: 1.5),
          borderRadius: BorderRadius.circular(10),
        ),
      );
}
