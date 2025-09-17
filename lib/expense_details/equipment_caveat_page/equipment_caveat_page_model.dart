import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/navbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'equipment_caveat_page_widget.dart' show EquipmentCaveatPageWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class EquipmentCaveatPageModel
    extends Model<EquipmentCaveatPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for notVehicleSwitch widget.
  bool? notVehicleSwitchValue;
  // State field(s) for notPPESwitch widget.
  bool? notPPESwitchValue;
  // State field(s) for notClothingSwitch widget.
  bool? notClothingSwitchValue;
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
