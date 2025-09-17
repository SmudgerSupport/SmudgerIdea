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
import 'dart:convert';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

/// Custom Action: Generate CSV from Firestore docs and open share sheet
Future<void> shareCSVFromDocs(List<DocumentReference> docs) async {
  final List<Map<String, dynamic>> allData = [];
  final Set<String> allFields = {};

  for (final docRef in docs) {
    final snapshot = await docRef.get();
    final data = snapshot.data() as Map<String, dynamic>?;

    if (data != null) {
      allData.add(data);
      allFields.addAll(data.keys);
    }
  }

  if (allData.isEmpty) {
    print("No data found for CSV export.");
    return;
  }

  // Remove fields you don't want in the CSV
  allFields.remove('evidence_images');

  final List<String> headers = allFields.toList();

  // Date formatter
  final DateFormat dateFormatter = DateFormat('HH:mm dd/MM/yy');

  // Build CSV string
  final StringBuffer csvBuffer = StringBuffer();
  csvBuffer.writeln(headers.join(',')); // header row

  for (final doc in allData) {
    final row = headers.map((field) {
      final value = doc[field];
      if (value == null) return '';

      // Convert Firestore Timestamp or DateTime to formatted string
      String str;
      if (value is Timestamp) {
        str = dateFormatter.format(value.toDate());
      } else if (value is DateTime) {
        str = dateFormatter.format(value);
      } else {
        str = value.toString();
      }

      final escaped =
          str.contains(',') || str.contains('"') || str.contains('\n')
              ? '"${str.replaceAll('"', '""')}"'
              : str;
      return escaped;
    }).join(',');
    csvBuffer.writeln(row);
  }

  // Save CSV to temporary file
  final Directory tempDir = await getTemporaryDirectory();
  final String csvPath = '${tempDir.path}/export.csv';
  final File file = File(csvPath);
  await file.writeAsString(csvBuffer.toString(), encoding: utf8);

  // Open share sheet
  await Share.shareXFiles([XFile(csvPath)], text: 'Here is your CSV export');
}
