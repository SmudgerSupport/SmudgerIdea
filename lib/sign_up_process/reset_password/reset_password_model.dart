import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'dart:ui';
import '/index.dart';
import 'reset_password_widget.dart' show ResetPasswordWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ResetPasswordModel extends Model<ResetPasswordWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for emailAddressLink widget.
  FocusNode? emailAddressLinkFocusNode;
  TextEditingController? emailAddressLinkTextController;
  String? Function(BuildContext, String?)?
      emailAddressLinkTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    emailAddressLinkFocusNode?.dispose();
    emailAddressLinkTextController?.dispose();
  }
}
