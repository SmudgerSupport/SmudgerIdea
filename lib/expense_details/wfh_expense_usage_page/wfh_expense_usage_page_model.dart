import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/navbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'wfh_expense_usage_page_widget.dart' show WfhExpenseUsagePageWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class WfhExpenseUsagePageModel
    extends Model<WfhExpenseUsagePageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for totalRoomsField widget.
  FocusNode? totalRoomsFieldFocusNode;
  TextEditingController? totalRoomsFieldTextController;
  String? Function(BuildContext, String?)?
      totalRoomsFieldTextControllerValidator;
  // State field(s) for businessRoomsField widget.
  FocusNode? businessRoomsFieldFocusNode;
  TextEditingController? businessRoomsFieldTextController;
  String? Function(BuildContext, String?)?
      businessRoomsFieldTextControllerValidator;
  // State field(s) for businessRoomsNamesField widget.
  FocusNode? businessRoomsNamesFieldFocusNode;
  TextEditingController? businessRoomsNamesFieldTextController;
  String? Function(BuildContext, String?)?
      businessRoomsNamesFieldTextControllerValidator;
  // State field(s) for percentField widget.
  FocusNode? percentFieldFocusNode;
  TextEditingController? percentFieldTextController;
  String? Function(BuildContext, String?)? percentFieldTextControllerValidator;
  // Model for Navbar component.
  late NavbarModel navbarModel;

  @override
  void initState(BuildContext context) {
    navbarModel = createModel(context, () => NavbarModel());
  }

  @override
  void dispose() {
    totalRoomsFieldFocusNode?.dispose();
    totalRoomsFieldTextController?.dispose();

    businessRoomsFieldFocusNode?.dispose();
    businessRoomsFieldTextController?.dispose();

    businessRoomsNamesFieldFocusNode?.dispose();
    businessRoomsNamesFieldTextController?.dispose();

    percentFieldFocusNode?.dispose();
    percentFieldTextController?.dispose();

    navbarModel.dispose();
  }
}
