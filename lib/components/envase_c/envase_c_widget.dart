import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'envase_c_model.dart';
export 'envase_c_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';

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

class EnvaseCWidget extends StatefulWidget {
  const EnvaseCWidget({
    super.key,
    required this.ref,
  });

  final DocumentReference? ref;

  @override
  State<EnvaseCWidget> createState() => _EnvaseCWidgetState();
}

class _EnvaseCWidgetState extends State<EnvaseCWidget> {
  late EnvaseCModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EnvaseCModel());
    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  // ── helpers tipograficos ───────────────────────────────
  TextStyle _syne(double size, FontWeight w, Color c) => GoogleFonts.syne(fontSize: size, fontWeight: w, color: c, letterSpacing: -0.3);

  TextStyle _dm(double size, FontWeight w, Color c) => GoogleFonts.dmSans(fontSize: size, fontWeight: w, color: c);

  // ── snackbar ───────────────────────────────────────────
  void _toast(String msg, {Color accent = _C.green}) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: _dm(13, FontWeight.w500, _C.tp)),
      backgroundColor: _C.surface3,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: accent.withOpacity(0.3)),
      ),
      margin: const EdgeInsets.all(20),
      duration: const Duration(milliseconds: 3500),
    ));
  }

  // ── dialogo de confirmacion ────────────────────────────
  Future<bool> _confirmDialog() async {
    return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: _C.surface2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: _C.border2),
            ),
            title: Text('Confirmar recogida', style: _syne(16, FontWeight.w700, _C.tp)),
            content: Text(
              'Se recogio esa cantidad?',
              style: _dm(14, FontWeight.w400, _C.ts),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text('No', style: _dm(13, FontWeight.w500, _C.tm)),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text('Si', style: _dm(13, FontWeight.w600, _C.amber)),
              ),
            ],
          ),
        ) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<EnvaseRecord>(
      stream: EnvaseRecord.getDocument(widget.ref!),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: _C.surface,
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.all(40),
            child: Center(
              child: SpinKitRotatingPlain(color: _C.amber, size: 36),
            ),
          );
        }

        final envase = snapshot.data!;

        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: _C.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            border: const Border(top: BorderSide(color: _C.border2)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── handle ─────────────────────────────────
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: _C.tm,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),

              // ── header ─────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: _C.amberDim,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.inventory_2_rounded, color: _C.amber, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Detalle Envase', style: _syne(16, FontWeight.w700, _C.tp)),
                    Text('Registra la recogida', style: _dm(12, FontWeight.w400, _C.tm)),
                  ]),
                ]),
              ),
              const SizedBox(height: 20),
              Divider(height: 1, color: _C.border2),
              const SizedBox(height: 20),

              // ── stat: cantidad actual ───────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: _C.surface2,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: _C.border),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(
                          'CANTIDAD ACTUAL',
                          style: _dm(9, FontWeight.w600, _C.tm).copyWith(letterSpacing: 0.9),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${envase.cantidad} unidades',
                          style: _syne(22, FontWeight.w800, _C.amber),
                        ),
                      ]),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: _C.amberDim,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.inventory_rounded, color: _C.amber, size: 20),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // ── label + input ───────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cuanto se va a recoger o se recogio?',
                      style: _dm(13, FontWeight.w500, _C.ts),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _model.textController,
                      focusNode: _model.textFieldFocusNode,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      style: _dm(15, FontWeight.w500, _C.tp),
                      decoration: InputDecoration(
                        hintText: 'Ingresa la cantidad...',
                        hintStyle: _dm(14, FontWeight.w400, _C.tm),
                        isDense: true,
                        filled: true,
                        fillColor: _C.surface2,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                        prefixIcon: const Icon(Icons.remove_circle_outline_rounded, color: _C.red, size: 20),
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
                      ),
                      validator: _model.textControllerValidator.asValidator(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ── boton registrar ─────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: GestureDetector(
                  onTap: () async {
                    final texto = _model.textController.text.trim();
                    if (texto.isEmpty) {
                      _toast('Ingresa una cantidad', accent: _C.red);
                      return;
                    }
                    final valor = double.tryParse(texto);
                    if (valor == null || valor <= 0) {
                      _toast('Cantidad invalida', accent: _C.red);
                      return;
                    }
                    if (valor > envase.cantidad) {
                      _toast('La cantidad supera el stock actual', accent: _C.red);
                      return;
                    }

                    final ok = await _confirmDialog();
                    if (!ok) return;

                    await widget.ref!.update({
                      ...mapToFirestore({
                        'cantidad': FieldValue.increment(-valor),
                      }),
                    });

                    if (mounted) context.safePop();
                    _toast('Envase registrado correctamente');
                  },
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      color: _C.amber,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: _C.amber.withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Text('Registrar recogida', style: _dm(14, FontWeight.w700, Colors.black)),
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        );
      },
    );
  }
}
