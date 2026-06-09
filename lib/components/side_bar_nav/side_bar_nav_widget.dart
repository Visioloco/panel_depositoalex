import '/auth/firebase_auth/auth_util.dart';
import '/components/gaseosa/gaseosa_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'side_bar_nav_model.dart';
export 'side_bar_nav_model.dart';

// ══════════════════════════════════════
// PALETA UNIFICADA DEL SISTEMA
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

// ══════════════════════════════════════
// TRANSICIÓN REUTILIZABLE (fade, 0ms)
// ══════════════════════════════════════
const _kFade = <String, dynamic>{
  '__transition_info__': TransitionInfo(
    hasTransition: true,
    transitionType: PageTransitionType.fade,
    duration: Duration.zero,
  ),
};

class SideBarNavWidget extends StatefulWidget {
  const SideBarNavWidget({super.key, int? sesion}) : sesion = sesion ?? 1;
  final int sesion;

  @override
  State<SideBarNavWidget> createState() => _SideBarNavWidgetState();
}

class _SideBarNavWidgetState extends State<SideBarNavWidget> {
  late SideBarNavModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SideBarNavModel());
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  // ── Tipografía ────────────────────────────────────────────
  TextStyle _syne(double size, FontWeight w, Color c) => GoogleFonts.syne(fontSize: size, fontWeight: w, color: c, letterSpacing: -0.3);

  TextStyle _dm(double size, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: size, fontWeight: w, color: c);

  // ════════════════════════════════════════════════════════
  // ITEM DE MENÚ
  // Usa goNamed en lugar de pushNamed para no acumular stack
  // y evitar recargas del sidebar al navegar.
  // ════════════════════════════════════════════════════════
  Widget _menuItem({
    required Widget icon,
    required String label,
    required bool active,
    required VoidCallback onTap,
    Color accent = _C.amber,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 3),
      child: GestureDetector(
        onTap: active ? null : onTap, // no navega si ya está en la ruta
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          width: double.infinity,
          height: 42,
          decoration: BoxDecoration(
            color: active ? accent.withOpacity(0.10) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: active ? accent.withOpacity(0.30) : Colors.transparent,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(children: [
              // Barra lateral activa
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 3,
                height: active ? 18 : 0,
                margin: const EdgeInsets.only(right: 10),
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              // Ícono
              IconTheme(
                data: IconThemeData(
                  color: active ? accent : _C.ts,
                  size: 16,
                ),
                child: icon,
              ),
              const SizedBox(width: 10),
              // Label
              Expanded(
                child: Text(
                  label,
                  style: _dm(
                    13,
                    active ? FontWeight.w700 : FontWeight.w500,
                    active ? accent : _C.ts,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  // ── Separador de sección ──────────────────────────────────
  Widget _section(String label) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 22, 0, 4),
        child: Row(children: [
          Text(
            label.toUpperCase(),
            style: _dm(9, FontWeight.w600, _C.tm).copyWith(letterSpacing: 1.4),
          ),
          const SizedBox(width: 8),
          Expanded(child: Container(height: 1, color: _C.border)),
        ]),
      );

  // ════════════════════════════════════════════════════════
  // BUILD
  // RepaintBoundary en el padre (productos_widget) ya aísla
  // este árbol. Aquí no se llama context.watch ni streams
  // para garantizar cero rebuilds por cambios externos.
  // ════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 230,
      height: double.infinity,
      decoration: const BoxDecoration(
        color: _C.surface,
        border: Border(right: BorderSide(color: _C.border)),
      ),
      child: Column(
        children: [
          // ── HEADER / PERFIL ───────────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: _C.border)),
            ),
            child: Column(children: [
              // Logo marca
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(color: _C.amber, shape: BoxShape.circle),
                ),
                const SizedBox(width: 8),
                Text('DEPÓSITO', style: _syne(13, FontWeight.w800, _C.tp)),
                const SizedBox(width: 4),
                Text('ALEX', style: _syne(13, FontWeight.w800, _C.amber)),
              ]),
              const SizedBox(height: 18),

              // Avatar
              AuthUserStreamWidget(
                builder: (context) => Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: _C.amber.withOpacity(0.4), width: 2),
                    boxShadow: [
                      BoxShadow(color: _C.amber.withOpacity(0.15), blurRadius: 14, offset: const Offset(0, 4)),
                    ],
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: NetworkImage(
                        valueOrDefault<String>(
                          currentUserPhoto,
                          'https://i.ibb.co/Vc4QDgPL/PERFILALEX.jpg',
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Nombre
              AuthUserStreamWidget(
                builder: (context) => Text(
                  valueOrDefault(currentUserDocument?.nombre, ''),
                  style: _syne(14, FontWeight.w700, _C.tp),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 6),

              // Badge rol
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: _C.amberDim,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: _C.amber.withOpacity(0.25)),
                ),
                child: Text('Admin', style: _dm(10, FontWeight.w600, _C.amber)),
              ),
            ]),
          ),

          // ── MENÚ ─────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── INVENTARIO ──────────────────────────
                  _section('Inventario'),

                  _menuItem(
                    icon: const FaIcon(FontAwesomeIcons.wineBottle),
                    label: 'Productos',
                    active: widget.sesion == 1,
                    onTap: () => context.goNamed(
                      ProductosWidget.routeName,
                      extra: _kFade,
                    ),
                  ),

                  _menuItem(
                    icon: const FaIcon(FontAwesomeIcons.box),
                    label: 'Envases',
                    active: widget.sesion == 15,
                    onTap: () => context.goNamed(
                      EnvaseWidget.routeName,
                      extra: _kFade,
                    ),
                  ),

                  _menuItem(
                    icon: const FaIcon(FontAwesomeIcons.archway),
                    label: 'Bodega',
                    active: widget.sesion == 7,
                    onTap: () async {
                      await showModalBottomSheet(
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        enableDrag: false,
                        context: context,
                        builder: (_) => Padding(
                          padding: MediaQuery.viewInsetsOf(context),
                          child: const SizedBox(height: 450, child: GaseosaWidget()),
                        ),
                      ).then((_) => safeSetState(() {}));
                    },
                  ),

                  // ── CLIENTES ────────────────────────────
                  _section('Clientes'),

                  _menuItem(
                    icon: const FaIcon(FontAwesomeIcons.users),
                    label: 'Clientes',
                    active: widget.sesion == 2,
                    onTap: () => context.goNamed(
                      CrearclientesWidget.routeName,
                      extra: _kFade,
                    ),
                  ),

                  // ── HISTORIAL ───────────────────────────
                  _section('Historial'),

                  _menuItem(
                    icon: const Icon(Icons.receipt_long_rounded),
                    label: 'Pedidos',
                    active: widget.sesion == 3,
                    accent: _C.blue,
                    onTap: () => context.goNamed(
                      HistorialWidget.routeName,
                      extra: _kFade,
                    ),
                  ),

                  _menuItem(
                    icon: const Icon(Icons.payments_rounded),
                    label: 'Abonos',
                    active: widget.sesion == 4,
                    accent: _C.blue,
                    onTap: () => context.goNamed(
                      HistorialAbonosWidget.routeName,
                      extra: _kFade,
                    ),
                  ),

                  // ── CUENTA ──────────────────────────────
                  _section('Cuenta'),

                  _menuItem(
                    icon: const Icon(Icons.account_circle_outlined),
                    label: 'Tu Perfil',
                    active: widget.sesion == 5,
                    accent: _C.green,
                    onTap: () => context.goNamed(
                      ProfilePageWidget.routeName,
                      extra: _kFade,
                    ),
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),

          // ── BOTÓN SALIR (siempre al fondo) ────────────
          Container(
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: _C.border)),
            ),
            padding: const EdgeInsets.all(14),
            child: GestureDetector(
              onTap: () async {
                final ok = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        backgroundColor: _C.surface2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: const BorderSide(color: _C.border2),
                        ),
                        title: Text('¿Desea salir?', style: _syne(16, FontWeight.w700, _C.tp)),
                        content: Text('Volverás al inicio de sesión.', style: _dm(14, FontWeight.w400, _C.ts)),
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

                if (ok) {
                  GoRouter.of(context).prepareAuthEvent();
                  await authManager.signOut();
                  GoRouter.of(context).clearRedirectLocation();
                  context.pushNamedAuth(SignInWidget.routeName, context.mounted);
                }
              },
              child: Container(
                width: double.infinity,
                height: 42,
                decoration: BoxDecoration(
                  color: _C.redDim,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: _C.red.withOpacity(0.20)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(children: [
                  const Icon(Icons.logout_rounded, color: _C.red, size: 17),
                  const SizedBox(width: 10),
                  Text('Cerrar Sesión', style: _dm(13, FontWeight.w600, _C.red)),
                ]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
