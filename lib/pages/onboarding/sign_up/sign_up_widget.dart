import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'sign_up_model.dart';
export 'sign_up_model.dart';

// ══════════════════════════════════════
// PALETA UNIFICADA (idéntica a sign_in y crearclientes)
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
  static const blue = Color(0xFF6366F1);
  static const blueDim = Color(0x1A6366F1);
  static const tp = Color(0xFFF1F0F5);
  static const ts = Color(0xFF8B8A9B);
  static const tm = Color(0xFF555468);
}

class SignUpWidget extends StatefulWidget {
  const SignUpWidget({super.key});

  static String routeName = 'signUp';
  static String routePath = 'signUp';

  @override
  State<SignUpWidget> createState() => _SignUpWidgetState();
}

class _SignUpWidgetState extends State<SignUpWidget> with SingleTickerProviderStateMixin {
  late SignUpModel _model;
  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SignUpModel());

    _model.emailAddressTextController ??= TextEditingController();
    _model.emailAddressFocusNode ??= FocusNode();
    _model.passwordTextController ??= TextEditingController();
    _model.passwordFocusNode ??= FocusNode();

    // Animación de entrada
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _animController.forward();
      safeSetState(() {});
    });
  }

  @override
  void dispose() {
    _animController.dispose();
    _model.dispose();
    super.dispose();
  }

  // ── tipografía ─────────────────────────────────────────
  TextStyle _syne(double s, FontWeight w, Color c) => GoogleFonts.syne(fontSize: s, fontWeight: w, color: c, letterSpacing: -0.3);

  TextStyle _dm(double s, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: s, fontWeight: w, color: c);

  // ── snackbar ───────────────────────────────────────────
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

  // ── decoración de inputs ───────────────────────────────
  InputDecoration _inputDeco({
    required String label,
    required String hint,
    required IconData icon,
    Widget? suffixIcon,
  }) =>
      InputDecoration(
        labelText: label,
        labelStyle: _dm(13, FontWeight.w400, _C.ts),
        hintText: hint,
        hintStyle: _dm(13, FontWeight.w400, _C.tm),
        prefixIcon: Icon(icon, size: 18, color: _C.amber),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: _C.surface2,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: _C.border2),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: _C.amber.withOpacity(0.5), width: 1.5),
          borderRadius: BorderRadius.circular(12),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: _C.red),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: _C.red, width: 1.5),
          borderRadius: BorderRadius.circular(12),
        ),
      );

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
        body: Stack(
          children: [
            // ── Decoración de fondo ────────────────────────
            Positioned(
              top: -100,
              left: -100,
              child: Container(
                width: 320,
                height: 320,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _C.blue.withOpacity(0.05),
                ),
              ),
            ),
            Positioned(
              bottom: -80,
              right: -80,
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _C.amber.withOpacity(0.04),
                ),
              ),
            ),

            // ── Contenido centrado ─────────────────────────
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                  child: FadeTransition(
                    opacity: _fadeAnim,
                    child: SlideTransition(
                      position: _slideAnim,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 440),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // ── Logo / ícono ─────────────────
                            _buildLogo(),
                            const SizedBox(height: 32),

                            // ── Tarjeta principal ────────────
                            _buildCard(),

                            const SizedBox(height: 28),

                            // ── Ya tengo cuenta ──────────────
                            _buildSignInRow(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ══════════════════════════════════════
  // LOGO / ÍCONO SUPERIOR
  // ══════════════════════════════════════
  Widget _buildLogo() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: _C.blueDim,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _C.blue.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(color: _C.blue.withOpacity(0.2), blurRadius: 20, offset: const Offset(0, 6)),
          ],
        ),
        child: const Icon(Icons.person_add_alt_1_rounded, color: _C.blue, size: 26),
      ),
      const SizedBox(height: 20),
      Text('Crear cuenta', style: _syne(30, FontWeight.w800, _C.tp)),
      const SizedBox(height: 6),
      Text(
        'Regístrate y empieza a gestionar tu depósito',
        style: _dm(14, FontWeight.w400, _C.tm),
      ),
    ]);
  }

  // ══════════════════════════════════════
  // TARJETA PRINCIPAL
  // ══════════════════════════════════════
  Widget _buildCard() {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _C.border2),
        boxShadow: [
          BoxShadow(color: _C.blue.withOpacity(0.05), blurRadius: 40, offset: const Offset(0, 10)),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // ── Cabecera ─────────────────────────────────
        Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Registro', style: _syne(18, FontWeight.w700, _C.tp)),
              const SizedBox(height: 3),
              Text('Completa tus datos para continuar', style: _dm(12, FontWeight.w400, _C.tm)),
            ]),
          ),
          // Badge "Nuevo"
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: _C.amberDim,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: _C.amber.withOpacity(0.25)),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Container(
                width: 5,
                height: 5,
                decoration: const BoxDecoration(color: _C.amber, shape: BoxShape.circle),
              ),
              const SizedBox(width: 5),
              Text('Nuevo', style: _dm(11, FontWeight.w600, _C.amber)),
            ]),
          ),
        ]),

        const SizedBox(height: 24),
        Divider(height: 1, color: _C.border2),
        const SizedBox(height: 24),

        // ── Campo Correo ──────────────────────────────
        Text('Correo electrónico', style: _dm(12, FontWeight.w600, _C.ts)),
        const SizedBox(height: 8),
        TextFormField(
          controller: _model.emailAddressTextController,
          focusNode: _model.emailAddressFocusNode,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          style: _dm(14, FontWeight.w400, _C.tp),
          decoration: _inputDeco(
            label: 'Correo',
            hint: 'ejemplo@correo.com',
            icon: Icons.alternate_email_rounded,
          ),
          validator: _model.emailAddressTextControllerValidator.asValidator(context),
        ),

        const SizedBox(height: 18),

        // ── Campo Contraseña ──────────────────────────
        Text('Contraseña', style: _dm(12, FontWeight.w600, _C.ts)),
        const SizedBox(height: 8),
        TextFormField(
          controller: _model.passwordTextController,
          focusNode: _model.passwordFocusNode,
          obscureText: !_model.passwordVisibility,
          textInputAction: TextInputAction.done,
          style: _dm(14, FontWeight.w400, _C.tp),
          decoration: _inputDeco(
            label: 'Contraseña',
            hint: '••••••••',
            icon: Icons.lock_outline_rounded,
            suffixIcon: InkWell(
              onTap: () => safeSetState(
                () => _model.passwordVisibility = !_model.passwordVisibility,
              ),
              focusNode: FocusNode(skipTraversal: true),
              borderRadius: BorderRadius.circular(8),
              child: Icon(
                _model.passwordVisibility ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                color: _C.ts,
                size: 20,
              ),
            ),
          ),
          validator: _model.passwordTextControllerValidator.asValidator(context),
        ),

        const SizedBox(height: 12),

        // ── Hint contraseña segura ────────────────────
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: _C.surface2,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: _C.border2),
          ),
          child: Row(children: [
            const Icon(Icons.info_outline_rounded, color: _C.tm, size: 14),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Usa al menos 8 caracteres con letras y números',
                style: _dm(11, FontWeight.w400, _C.tm),
              ),
            ),
          ]),
        ),

        const SizedBox(height: 28),

        // ── Botón Registrarse ─────────────────────────
        SizedBox(
          width: double.infinity,
          height: 50,
          child: GestureDetector(
            onTap: () async {
              GoRouter.of(context).prepareAuthEvent();
              final user = await authManager.createAccountWithEmail(
                context,
                _model.emailAddressTextController.text,
                _model.passwordTextController.text,
              );
              if (user == null) {
                _toast('No se pudo crear la cuenta', accent: _C.red);
                return;
              }
              context.pushNamedAuth(
                CreateProfileWidget.routeName,
                context.mounted,
                queryParameters: {
                  'correo': serializeParam(
                    _model.emailAddressTextController.text,
                    ParamType.String,
                  ),
                  'clave': serializeParam(
                    _model.passwordTextController.text,
                    ParamType.String,
                  ),
                }.withoutNulls,
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: _C.amber,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: _C.amber.withOpacity(0.35),
                    blurRadius: 16,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.person_add_alt_1_rounded, color: Colors.black, size: 20),
                const SizedBox(width: 10),
                Text('Crear cuenta', style: _syne(15, FontWeight.w700, Colors.black)),
              ]),
            ),
          ),
        ),
      ]),
    );
  }

  // ══════════════════════════════════════
  // FILA YA TENGO CUENTA
  // ══════════════════════════════════════
  Widget _buildSignInRow() {
    return GestureDetector(
      onTap: () => context.pushNamed(SignInWidget.routeName),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        decoration: BoxDecoration(
          color: _C.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _C.border2),
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(
            '¿Ya tienes cuenta?',
            style: _dm(13, FontWeight.w400, _C.ts),
          ),
          const SizedBox(width: 6),
          Text(
            'Iniciar sesión',
            style: _dm(13, FontWeight.w700, _C.amber),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.arrow_forward_ios_rounded, color: _C.amber, size: 12),
        ]),
      ),
    );
  }
}
