import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/navbar_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'monthly_reimbursement_profile_page_widget.dart'
    show MonthlyReimbursementProfilePageWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class MonthlyReimbursementProfilePageModel
    extends Model<MonthlyReimbursementProfilePageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for monthlyReimbursementDropdown widget.
  String? monthlyReimbursementDropdownValue;
  FormFieldController<String>? monthlyReimbursementDropdownValueController;
  // State field(s) for otherField widget.
  FocusNode? otherFieldFocusNode;
  TextEditingController? otherFieldTextController;
  String? Function(BuildContext, String?)? otherFieldTextControllerValidator;
  // Model for Navbar component.
  late NavbarModel navbarModel;

  @override
  void initState(BuildContext context) {
    navbarModel = createModel(context, () => NavbarModel());
  }

  @override
  void dispose() {
    otherFieldFocusNode?.dispose();
    otherFieldTextController?.dispose();

    navbarModel.dispose();
  }
}
