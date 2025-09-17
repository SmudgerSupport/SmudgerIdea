import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/components/file_upload_widget.dart';
import '/components/navbar_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/index.dart';
import 'evidence_page_widget.dart' show EvidencePageWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class EvidencePageModel extends Model<EvidencePageWidget> {
  ///  Local state fields for this page.

  List<FFUploadedFile> localMediaList = [];
  void addToLocalMediaList(FFUploadedFile item) => localMediaList.add(item);
  void removeFromLocalMediaList(FFUploadedFile item) =>
      localMediaList.remove(item);
  void removeAtIndexFromLocalMediaList(int index) =>
      localMediaList.removeAt(index);
  void insertAtIndexInLocalMediaList(int index, FFUploadedFile item) =>
      localMediaList.insert(index, item);
  void updateLocalMediaListAtIndex(
          int index, Function(FFUploadedFile) updateFn) =>
      localMediaList[index] = updateFn(localMediaList[index]);

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_localEvidenceCamera = false;
  FFUploadedFile uploadedLocalFile_localEvidenceCamera =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_localEvidenceCamera = '';

  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // Model for Navbar component.
  late NavbarModel navbarModel;

  @override
  void initState(BuildContext context) {
    navbarModel = createModel(context, () => NavbarModel());
  }

  @override
  void dispose() {
    navbarModel.dispose();
  }
}
