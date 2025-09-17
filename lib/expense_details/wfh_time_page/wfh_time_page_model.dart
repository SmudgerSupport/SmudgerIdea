import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/navbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'wfh_time_page_widget.dart' show WfhTimePageWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class WfhTimePageModel extends Model<WfhTimePageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for payeWeeksField widget.
  FocusNode? payeWeeksFieldFocusNode;
  TextEditingController? payeWeeksFieldTextController;
  String? Function(BuildContext, String?)?
      payeWeeksFieldTextControllerValidator;
  // State field(s) for seHoursPerMonthField widget.
  FocusNode? seHoursPerMonthFieldFocusNode;
  TextEditingController? seHoursPerMonthFieldTextController;
  String? Function(BuildContext, String?)?
      seHoursPerMonthFieldTextControllerValidator;
  // State field(s) for seMonthsField widget.
  FocusNode? seMonthsFieldFocusNode;
  TextEditingController? seMonthsFieldTextController;
  String? Function(BuildContext, String?)? seMonthsFieldTextControllerValidator;
  // Model for Navbar component.
  late NavbarModel navbarModel;

  @override
  void initState(BuildContext context) {
    navbarModel = createModel(context, () => NavbarModel());
  }

  @override
  void dispose() {
    payeWeeksFieldFocusNode?.dispose();
    payeWeeksFieldTextController?.dispose();

    seHoursPerMonthFieldFocusNode?.dispose();
    seHoursPerMonthFieldTextController?.dispose();

    seMonthsFieldFocusNode?.dispose();
    seMonthsFieldTextController?.dispose();

    navbarModel.dispose();
  }
}
