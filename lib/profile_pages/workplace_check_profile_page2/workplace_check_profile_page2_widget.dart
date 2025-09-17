import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/navbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'workplace_check_profile_page2_model.dart';
export 'workplace_check_profile_page2_model.dart';

/// Create an input page where the user is prompted to enter their name, with
/// a progress bar at the top and a confirm button at the bottom
class WorkplaceCheckProfilePage2Widget extends StatefulWidget {
  const WorkplaceCheckProfilePage2Widget({super.key});

  static String routeName = 'WorkplaceCheckProfilePage2';
  static String routePath = '/workplaceCheckProfilePage2';

  @override
  State<WorkplaceCheckProfilePage2Widget> createState() =>
      _WorkplaceCheckProfilePage2WidgetState();
}

class _WorkplaceCheckProfilePage2WidgetState
    extends State<WorkplaceCheckProfilePage2Widget> {
  late WorkplaceCheckProfilePage2Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WorkplaceCheckProfilePage2Model());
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
                                Expanded(
                                  child: Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 44.0, 0.0),
                                      child: LinearPercentIndicator(
                                        percent: 0.5,
                                        lineHeight: 6.0,
                                        animation: true,
                                        animateFromLastPercent: true,
                                        progressColor:
                                            Theme.of(context)
                                                .primaryText,
                                        backgroundColor:
                                            Theme.of(context)
                                                .primary,
                                        barRadius: Radius.circular(14.0),
                                        padding: EdgeInsets.zero,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 20.0),
                            child: AuthUserStreamWidget(
                              builder: (context) => Text(
                                valueOrDefault<bool>(
                                            currentUserDocument?.paye, false) ==
                                        true
                                    ? 'Do you expect to be at your primary workplace for 24 months or less?'
                                    : 'Do you travel from place to place during your work, without having one fixed base?',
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
                          ),
                          AuthUserStreamWidget(
                            builder: (context) => Text(
                              valueOrDefault<bool>(
                                          currentUserDocument?.paye, false) ==
                                      true
                                  ? 'A workplace is ‘temporary’ if you attend for a limited purpose or duration. Part of this test is whether you\'ve been assigned their for two years or less.'
                                  : 'If that sounds like you, HMRC usually sees this as “itinerant work.” In plain English: your job is on the move, so most of that travel counts as a genuine business expense.',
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
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 40.0, 0.0, 20.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 20.0),
                                    child: FFButtonWidget(
                                      onPressed: () async {
                                        if (valueOrDefault<bool>(
                                                currentUserDocument?.paye,
                                                false) ==
                                            true) {
                                          await currentUserReference!
                                              .update(createUsersRecordData(
                                            workplace: 'temporary',
                                          ));
                                        } else {
                                          await currentUserReference!
                                              .update(createUsersRecordData(
                                            workplace: 'itinerant',
                                          ));
                                        }

                                        context.pushNamed(
                                            AccountSettingsPageWidget
                                                .routeName);
                                      },
                                      text: 'Yes',
                                      options: FFButtonOptions(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        height: 54.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: Theme.of(context)
                                            .primary,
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
                                              color:
                                                  Theme.of(context)
                                                      .primaryText,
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
                                        elevation: 0.0,
                                        borderRadius:
                                            BorderRadius.circular(14.0),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 20.0),
                                    child: FFButtonWidget(
                                      onPressed: () async {
                                        if (valueOrDefault<bool>(
                                                currentUserDocument?.paye,
                                                false) ==
                                            true) {
                                          context.pushNamed(
                                              WorkplaceCheckProfilePage3Widget
                                                  .routeName);
                                        } else {
                                          await currentUserReference!
                                              .update(createUsersRecordData(
                                            workplace: 'permanent',
                                          ));

                                          context.pushNamed(
                                              AccountSettingsPageWidget
                                                  .routeName);
                                        }
                                      },
                                      text: 'No',
                                      options: FFButtonOptions(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        height: 54.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: Theme.of(context)
                                            .primary,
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
                                              color:
                                                  Theme.of(context)
                                                      .primaryText,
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
                                        elevation: 0.0,
                                        borderRadius:
                                            BorderRadius.circular(14.0),
                                      ),
                                    ),
                                  ),
                                ],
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
                  page: 'WorkplaceCheckProfilePage2',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
