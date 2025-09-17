import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/navbar_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'mile_log_page_widget.dart' show MileLogPageWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class MileLogPageModel extends Model<MileLogPageWidget> {
  ///  Local state fields for this page.

  DocumentReference? currentExpenseRefLocal;

  String? startPostcode = '';

  String? endPostcode;

  int? milesTravelled;

  ///  State fields for stateful widgets in this page.

  // State field(s) for costField widget.
  FocusNode? costFieldFocusNode1;
  TextEditingController? costFieldTextController1;
  String? Function(BuildContext, String?)? costFieldTextController1Validator;
  // State field(s) for costField widget.
  FocusNode? costFieldFocusNode2;
  TextEditingController? costFieldTextController2;
  String? Function(BuildContext, String?)? costFieldTextController2Validator;
  // State field(s) for costField widget.
  FocusNode? costFieldFocusNode3;
  TextEditingController? costFieldTextController3;
  String? Function(BuildContext, String?)? costFieldTextController3Validator;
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
    costFieldFocusNode1?.dispose();
    costFieldTextController1?.dispose();

    costFieldFocusNode2?.dispose();
    costFieldTextController2?.dispose();

    costFieldFocusNode3?.dispose();
    costFieldTextController3?.dispose();

    navbarModel.dispose();
  }
}
