import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/index.dart';
import 'file_upload_widget.dart' show FileUploadWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FileUploadModel extends Model<FileUploadWidget> {
  ///  Local state fields for this component.

  List<FFUploadedFile> mediaList = [];
  void addToMediaList(FFUploadedFile item) => mediaList.add(item);
  void removeFromMediaList(FFUploadedFile item) => mediaList.remove(item);
  void removeAtIndexFromMediaList(int index) => mediaList.removeAt(index);
  void insertAtIndexInMediaList(int index, FFUploadedFile item) =>
      mediaList.insert(index, item);
  void updateMediaListAtIndex(int index, Function(FFUploadedFile) updateFn) =>
      mediaList[index] = updateFn(mediaList[index]);

  ///  State fields for stateful widgets in this component.

  bool isDataUploading_localEvidenceGallery = false;
  List<FFUploadedFile> uploadedLocalFiles_localEvidenceGallery = [];
  List<String> uploadedFileUrls_localEvidenceGallery = [];

  bool isDataUploading_localEvidenceFile = false;
  List<FFUploadedFile> uploadedLocalFiles_localEvidenceFile = [];
  List<String> uploadedFileUrls_localEvidenceFile = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
