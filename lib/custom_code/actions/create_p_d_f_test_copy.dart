// Automatic  imports
import '/backend/backend.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:intl/intl.dart'; // Add this import for formatting
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:open_file/open_file.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> createPDFTestCopy(List<DocumentReference> docs) async {
  final Directory tempDir = await getTemporaryDirectory();
  final String tempPath = tempDir.path;

  final pw.Document pdf = pw.Document();
  final DateFormat dateFormatter = DateFormat('HH:mm dd/MM/yy');

  const String disclaimer = 'Disclaimer: Smudger is not providing tax advice. '
      'Users should consult HMRC or a qualified advisor before filing.';

  // Fetch and process each document
  for (final docRef in docs) {
    final snapshot = await docRef.get();
    final data = snapshot.data() as Map<String, dynamic>?;

    if (data != null && data.isNotEmpty) {
      // Filter out unwanted fields
      final filteredEntries =
          data.entries.where((entry) => entry.key != 'evidence_images');

      // Build content string with date formatting
      final content = filteredEntries.map((entry) {
        final value = entry.value;
        String formattedValue;

        if (value is DateTime) {
          formattedValue = dateFormatter.format(value);
        } else if (value is Timestamp) {
          // Firestore Timestamp
          formattedValue = dateFormatter.format(value.toDate());
        } else if (value is int || value is double) {
          // Heuristic: treat large numbers as milliseconds since epoch
          if (value > 1000000000) {
            final date = DateTime.fromMillisecondsSinceEpoch(value.toInt());
            formattedValue = dateFormatter.format(date);
          } else {
            formattedValue = value.toString();
          }
        } else {
          formattedValue = value?.toString() ?? 'N/A';
        }

        return '${entry.key}: $formattedValue';
      }).join('\n');

      pdf.addPage(pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(child: pw.Text(content)),
              pw.Divider(),
              pw.Text(disclaimer,
                  style: pw.TextStyle(fontSize: 8, color: PdfColors.grey)),
            ],
          );
        },
      ));
    }
  }

  // Save and open the PDF
  final String pdfPath = '$tempPath/example.pdf';
  final File file = File(pdfPath);
  await file.writeAsBytes(await pdf.save());
  OpenFile.open(pdfPath);
}
