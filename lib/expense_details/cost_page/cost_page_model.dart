import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/navbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'cost_page_widget.dart' show CostPageWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class CostPageModel extends Model<CostPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for costField widget.
  FocusNode? costFieldFocusNode;
  TextEditingController? costFieldTextController;
  String? Function(BuildContext, String?)? costFieldTextControllerValidator;
  // State field(s) for nameField widget.
  FocusNode? nameFieldFocusNode;
  TextEditingController? nameFieldTextController;
  String? Function(BuildContext, String?)? nameFieldTextControllerValidator;
  DateTime? datePicked;
  // Model for Navbar component.
  late NavbarModel navbarModel;

  @override
  void initState(BuildContext context) {
    navbarModel = createModel(context, () => NavbarModel());
  }

  @override
  void dispose() {
    costFieldFocusNode?.dispose();
    costFieldTextController?.dispose();

    nameFieldFocusNode?.dispose();
    nameFieldTextController?.dispose();

    navbarModel.dispose();
  }
}
