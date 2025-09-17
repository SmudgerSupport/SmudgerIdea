import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/navbar_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'default_vehicle_profile_page_model.dart';
export 'default_vehicle_profile_page_model.dart';

/// Create an input page where the user is prompted to enter their name, with
/// a progress bar at the top and a confirm button at the bottom
class DefaultVehicleProfilePageWidget extends StatefulWidget {
  const DefaultVehicleProfilePageWidget({super.key});

  static String routeName = 'defaultVehicleProfilePage';
  static String routePath = '/defaultVehicleProfilePage';

  @override
  State<DefaultVehicleProfilePageWidget> createState() =>
      _DefaultVehicleProfilePageWidgetState();
}

class _DefaultVehicleProfilePageWidgetState
    extends State<DefaultVehicleProfilePageWidget> {
  late DefaultVehicleProfilePageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DefaultVehicleProfilePageModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Theme.of(context).primaryBackground,
        body: Stack(
          children: [
            ListView(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 100.0),
                  child: Container(
                    decoration: BoxDecoration(),
                    child: Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          40.0, 100.0, 40.0, 0.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 40.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 20.0, 0.0),
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      context.safePop();
                                    },
                                    child: Icon(
                                      Icons.arrow_back,
                                      color: Theme.of(context)
                                          .primaryText,
                                      size: 24.0,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 20.0),
                            child: Text(
                              'What is your primary method of travel?',
                              textAlign: TextAlign.start,
                              style: Theme.of(context)
                                  .headlineSmall
                                  .override(
                                    font: GoogleFonts.openSans(
                                      fontWeight: Theme.of(context)
                                          .headlineSmall
                                          .fontWeight,
                                      fontStyle: Theme.of(context)
                                          .headlineSmall
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: Theme.of(context)
                                        .headlineSmall
                                        .fontWeight,
                                    fontStyle: Theme.of(context)
                                        .headlineSmall
                                        .fontStyle,
                                  ),
                            ),
                          ),
                          Text(
                            'Different types of vehicles are eligible for different types of relief. You can always change your default later or adjust for individual expenses.',
                            textAlign: TextAlign.start,
                            style: Theme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.openSans(
                                    fontWeight: Theme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: Theme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: Theme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: Theme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 40.0, 0.0, 0.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 20.0),
                                  child: DropDown<String>(
                                    controller: _model
                                            .defaultVehicleDropdownValueController ??=
                                        FormFieldController<String>(null),
                                    options: [
                                      'Own Car/Van',
                                      'Own Motorbike',
                                      'Own Bicycle',
                                      'Train',
                                      'Bus',
                                      'Ferry',
                                      'Airplane',
                                      'Other'
                                    ],
                                    onChanged: (val) => safeSetState(() =>
                                        _model.defaultVehicleDropdownValue =
                                            val),
                                    height: 54.0,
                                    maxHeight: 300.0,
                                    searchHintTextStyle:
                                        Theme.of(context)
                                            .labelSmall
                                            .override(
                                              font: GoogleFonts.openSans(
                                                fontWeight:
                                                    Theme.of(context)
                                                        .labelSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    Theme.of(context)
                                                        .labelSmall
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  Theme.of(context)
                                                      .labelSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  Theme.of(context)
                                                      .labelSmall
                                                      .fontStyle,
                                            ),
                                    searchTextStyle:
                                        Theme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.openSans(
                                                fontWeight:
                                                    Theme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    Theme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  Theme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  Theme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                    textStyle: Theme.of(context)
                                        .titleSmall
                                        .override(
                                          font: GoogleFonts.openSans(
                                            fontWeight:
                                                Theme.of(context)
                                                    .titleSmall
                                                    .fontWeight,
                                            fontStyle:
                                                Theme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              Theme.of(context)
                                                  .titleSmall
                                                  .fontWeight,
                                          fontStyle:
                                              Theme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                    hintText: 'Default Vehicle',
                                    searchHintText: 'Search',
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: Theme.of(context)
                                          .secondaryText,
                                      size: 24.0,
                                    ),
                                    fillColor:
                                        Theme.of(context).primary,
                                    elevation: 0.0,
                                    borderColor: Colors.transparent,
                                    borderWidth: 0.0,
                                    borderRadius: 14.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        20.0, 0.0, 20.0, 0.0),
                                    hidesUnderline: true,
                                    isOverButton: false,
                                    isSearchable: true,
                                    isMultiSelect: false,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 20.0, 0.0, 40.0),
                            child: FFButtonWidget(
                              onPressed: () async {
                                await currentUserReference!
                                    .update(createUsersRecordData(
                                  defaultVehicle:
                                      _model.defaultVehicleDropdownValue,
                                ));

                                context.pushNamed(
                                    AccountSettingsPageWidget.routeName);
                              },
                              text: 'Confirm',
                              options: FFButtonOptions(
                                width: MediaQuery.sizeOf(context).width * 1.0,
                                height: 54.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: Theme.of(context).primaryText,
                                textStyle: Theme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.openSans(
                                        fontWeight: Theme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: Theme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color: Colors.white,
                                      letterSpacing: 0.0,
                                      fontWeight: Theme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: Theme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                elevation: 0.0,
                                borderRadius: BorderRadius.circular(14.0),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Align(
              alignment: AlignmentDirectional(0.0, 1.0),
              child: wrapWithModel(
                model: _model.navbarModel,
                updateCallback: () => safeSetState(() {}),
                child: NavbarWidget(
                  page: 'defaultVehicleProfilePage',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
