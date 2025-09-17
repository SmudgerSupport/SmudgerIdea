// Automatic  imports
import '/backend/backend.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:open_file/open_file.dart';

/// NOTE: `expense` stays a List<String>.
/// Add a SECOND input param in  named `category` (List<String>) and bind it.
Future<void> createSimplePDFCopyCopy(
    List<String> expense, List<String> category) async {
  // Safety: pair items by the shorter list so we don't index out of range.
  final int count =
      expense.length < category.length ? expense.length : category.length;

  // Create the PDF
  final pdf = pw.Document();
  pdf.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      build: (_) => [
        pw.Text(
          'Expense Report',
          style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 16),
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: List.generate(
            count,
            (i) => pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 8),
              child: pw.Text('Expense ${i + 1} ${expense[i]}, ${category[i]}'),
            ),
          ),
        ),
      ],
    ),
  );

  // Save + open
  final dir = await getTemporaryDirectory();
  final pdfPath = '${dir.path}/example.pdf';
  final file = File(pdfPath);
  await file.writeAsBytes(await pdf.save());
  OpenFile.open(pdfPath);
}
