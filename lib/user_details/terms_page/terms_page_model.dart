import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'terms_page_widget.dart' show TermsPageWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class TermsPageModel extends Model<TermsPageWidget> {
  ///  Local state fields for this page.

  bool showPrivacyPolicy = false;

  bool showTerms = false;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
