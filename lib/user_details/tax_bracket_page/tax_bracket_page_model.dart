import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'tax_bracket_page_widget.dart' show TaxBracketPageWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class TaxBracketPageModel extends Model<TaxBracketPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for nationDropdown widget.
  String? nationDropdownValue;
  FormFieldController<String>? nationDropdownValueController;
  // State field(s) for bracketDropdown widget.
  String? bracketDropdownValue1;
  FormFieldController<String>? bracketDropdownValueController1;
  // State field(s) for bracketDropdown widget.
  String? bracketDropdownValue2;
  FormFieldController<String>? bracketDropdownValueController2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
