// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'dart:typed_data';

Future<void> generarTiquePDFDesdeReferenciasCopy(
  List<DocumentReference> sdd,
  String ncliente,
  String logoUrl,
) async {
  final pdf = pw.Document();
  final formatter = NumberFormat.currency(locale: 'es_CO', symbol: r'$', decimalDigits: 0);
  final fecha = DateFormat('dd/MM/yyyy').format(DateTime.now());
  final numeroFactura = DateTime.now().millisecondsSinceEpoch.remainder(100000);

  // Descargar logo
  Uint8List? logoBytes;
  try {
    final response = await http.get(Uri.parse(logoUrl));
    if (response.statusCode == 200) {
      logoBytes = response.bodyBytes;
    }
  } catch (e) {
    print('Error cargando logo: $e');
  }

  num total = 0;
  final filas = <List<String>>[];

  for (final ref in sdd) {
    final docSnap = await ref.get();
    if (!docSnap.exists) continue;

    final data = docSnap.data() as Map<String, dynamic>;

    final nombre = (data['nombre'] ?? 'Sin nombre').toString();
    final cantidad = (data['cantidad'] ?? 0) as int;
    final precio = (data['precio'] ?? 0) as num;
    final unitario = cantidad > 0 ? precio / cantidad : 0;

    total += precio;

    filas.add([
      nombre,
      cantidad.toString(),
      formatter.format(unitario),
      formatter.format(precio),
    ]);
  }

  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.roll80,
      margin: pw.EdgeInsets.symmetric(horizontal: 5, vertical: 10),
      build: (context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            // ── Logo ──────────────────────────────────
            if (logoBytes != null)
              pw.Center(
                child: pw.Image(pw.MemoryImage(logoBytes), width: 80),
              ),
            pw.SizedBox(height: 5),

            // ── Título principal: TIQUE DE BODEGA ─────
            pw.Center(
              child: pw.Text(
                'TIQUE DE BODEGA',
                style: pw.TextStyle(
                  fontSize: 12,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
            pw.SizedBox(height: 2),

            // ── Subtítulo ─────────────────────────────
            pw.Center(
              child: pw.Text(
                'INVENTARIO EN BODEGA',
                style: pw.TextStyle(
                  fontSize: 9,
                  fontStyle: pw.FontStyle.italic,
                ),
              ),
            ),
            pw.SizedBox(height: 5),

            // ── Datos de la empresa y factura ─────────
            pw.Text('Depósito Alex', style: pw.TextStyle(fontSize: 10)),
            pw.Text('Tel: 3206209573', style: pw.TextStyle(fontSize: 10)),
            pw.Text('Factura Nº: $numeroFactura', style: pw.TextStyle(fontSize: 10)),
            pw.Text('Fecha: $fecha', style: pw.TextStyle(fontSize: 10)),

            // ── Nombre del cliente ────────────────────
            pw.Text('Cliente: $ncliente', style: pw.TextStyle(fontSize: 10)),
            pw.SizedBox(height: 5),

            pw.Text('Productos:', style: pw.TextStyle(fontSize: 10)),
            pw.SizedBox(height: 3),

            // ── Tabla de productos ────────────────────
            pw.Table(
              border: pw.TableBorder.all(width: 0.3),
              columnWidths: {
                0: pw.FlexColumnWidth(3.8),
                1: pw.FlexColumnWidth(1.2),
                2: pw.FlexColumnWidth(1.8),
                3: pw.FlexColumnWidth(3.2),
              },
              children: [
                // Encabezado
                pw.TableRow(
                  decoration: pw.BoxDecoration(color: PdfColors.grey300),
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text('Producto', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 8)),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text('Cant.', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 8)),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text('Unit.', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 8)),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(2),
                      child: pw.Text('Total', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 8)),
                    ),
                  ],
                ),
                // Filas dinámicas
                ...filas.map((fila) {
                  return pw.TableRow(
                    children: [
                      pw.Padding(
                        padding: pw.EdgeInsets.all(2),
                        child: pw.Text(
                          fila[0],
                          style: pw.TextStyle(fontSize: 7),
                          maxLines: 2,
                          softWrap: true,
                          overflow: pw.TextOverflow.visible,
                        ),
                      ),
                      pw.Padding(
                        padding: pw.EdgeInsets.all(2),
                        child: pw.Text(fila[1], style: pw.TextStyle(fontSize: 7)),
                      ),
                      pw.Padding(
                        padding: pw.EdgeInsets.all(2),
                        child: pw.Text(fila[2], style: pw.TextStyle(fontSize: 7)),
                      ),
                      pw.Padding(
                        padding: pw.EdgeInsets.all(2),
                        child: pw.Text(fila[3], style: pw.TextStyle(fontSize: 7)),
                      ),
                    ],
                  );
                }),
              ],
            ),

            pw.SizedBox(height: 5),

            // ── Total ─────────────────────────────────
            pw.Text(
              'TOTAL: ${formatter.format(total)}',
              style: pw.TextStyle(
                fontSize: 11,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 10),

            // ── Pie de página ─────────────────────────
            pw.Center(
              child: pw.Text(
                '¡Gracias por tu compra!',
                style: pw.TextStyle(
                  fontSize: 9,
                  fontStyle: pw.FontStyle.italic,
                ),
              ),
            ),
          ],
        );
      },
    ),
  );

  await Printing.layoutPdf(
    onLayout: (PdfPageFormat format) async => pdf.save(),
  );
}
