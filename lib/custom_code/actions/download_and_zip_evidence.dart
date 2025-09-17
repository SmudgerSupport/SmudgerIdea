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
import 'dart:typed_data';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:archive/archive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

Future<String> downloadAndZipEvidence(
    List<String> urls, List<String> names) async {
  if (urls.isEmpty || names.isEmpty || urls.length != names.length) {
    throw Exception(
        "URLs and names must be non-empty and have the same length.");
  }

  final storage = FirebaseStorage.instance;
  final archive = Archive();

  for (int i = 0; i < urls.length; i++) {
    final url = urls[i];
    final name = names[i];

    try {
      // Convert download URL → storage path if needed
      String filePath;
      if (url.startsWith("gs://")) {
        filePath = url.replaceFirst(RegExp(r"^gs://[^/]+/"), "");
      } else if (url.contains("/o/")) {
        filePath = Uri.decodeComponent(url.split("/o/")[1].split("?").first);
      } else {
        filePath = url;
      }

      final ref = storage.ref(filePath);
      final Uint8List? data = await ref.getData();

      if (data != null) {
        // Use the name from the argument as the filename
        final extension =
            filePath.contains('.') ? '.' + filePath.split('.').last : '';
        final filename = "$name$extension";
        archive.addFile(ArchiveFile(filename, data.length, data));
      }
    } catch (e) {
      print("Error downloading $url: $e");
    }
  }

  // Encode ZIP
  final zipData = ZipEncoder().encode(archive);

  // Save to temp dir
  final dir = await getTemporaryDirectory();
  final zipPath =
      "${dir.path}/evidence_export_${DateTime.now().millisecondsSinceEpoch}.zip";
  final zipFile = File(zipPath);

  // Write bytes safely (handle null)
  await zipFile.writeAsBytes(zipData ?? []);

  // Share immediately
  await Share.shareXFiles([XFile(zipPath)],
      text: "Here’s your Smudger evidence export.");

  return zipFile.path;
}
