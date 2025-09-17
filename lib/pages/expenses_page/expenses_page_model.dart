import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/navbar_widget.dart';
import '/components/offset_x_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'expenses_page_widget.dart' show ExpensesPageWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ExpensesPageModel extends Model<ExpensesPageWidget> {
  ///  Local state fields for this page.

  bool? deductibleornot;

  DateTime? dateFrom;

  DateTime? dateTo;

  ///  State fields for stateful widgets in this page.

  List<ExpensesRecord>? expensesPagePreviousSnapshot;
  // State field(s) for deductibleSwitch widget.
  bool? deductibleSwitchValue;
  DateTime? datePicked1;
  DateTime? datePicked2;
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
