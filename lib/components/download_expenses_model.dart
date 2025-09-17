import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'download_expenses_widget.dart' show DownloadExpensesWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DownloadExpensesModel extends Model<DownloadExpensesWidget> {
  ///  Local state fields for this component.

  bool? deductibleornot;

  DateTime? dateFrom;

  DateTime? dateTo;

  List<String> flatEvidence = [];
  void addToFlatEvidence(String item) => flatEvidence.add(item);
  void removeFromFlatEvidence(String item) => flatEvidence.remove(item);
  void removeAtIndexFromFlatEvidence(int index) => flatEvidence.removeAt(index);
  void insertAtIndexInFlatEvidence(int index, String item) =>
      flatEvidence.insert(index, item);
  void updateFlatEvidenceAtIndex(int index, Function(String) updateFn) =>
      flatEvidence[index] = updateFn(flatEvidence[index]);

  List<String> flatEvidenceNames = [];
  void addToFlatEvidenceNames(String item) => flatEvidenceNames.add(item);
  void removeFromFlatEvidenceNames(String item) =>
      flatEvidenceNames.remove(item);
  void removeAtIndexFromFlatEvidenceNames(int index) =>
      flatEvidenceNames.removeAt(index);
  void insertAtIndexInFlatEvidenceNames(int index, String item) =>
      flatEvidenceNames.insert(index, item);
  void updateFlatEvidenceNamesAtIndex(int index, Function(String) updateFn) =>
      flatEvidenceNames[index] = updateFn(flatEvidenceNames[index]);

  ///  State fields for stateful widgets in this component.

  // State field(s) for deductibleSwitch widget.
  bool? deductibleSwitchValue;
  DateTime? datePicked1;
  DateTime? datePicked2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
