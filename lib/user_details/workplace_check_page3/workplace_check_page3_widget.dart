import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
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
import 'workplace_check_page3_model.dart';
export 'workplace_check_page3_model.dart';

/// Create an input page where the user is prompted to enter their name, with
/// a progress bar at the top and a confirm button at the bottom
class WorkplaceCheckPage3Widget extends StatefulWidget {
  const WorkplaceCheckPage3Widget({super.key});

  static String routeName = 'WorkplaceCheckPage3';
  static String routePath = '/workplaceCheckPage3';

  @override
  State<WorkplaceCheckPage3Widget> createState() =>
      _WorkplaceCheckPage3WidgetState();
}

class _WorkplaceCheckPage3WidgetState extends State<WorkplaceCheckPage3Widget> {
  late WorkplaceCheckPage3Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WorkplaceCheckPage3Model());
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
        body: ListView(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          scrollDirection: Axis.vertical,
          children: [
            Container(
              decoration: BoxDecoration(),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(40.0, 100.0, 40.0, 0.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 40.0),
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
                                color: Theme.of(context).primaryText,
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
                                      Theme.of(context).primaryText,
                                  backgroundColor:
                                      Theme.of(context).primary,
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
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 20.0),
                      child: Text(
                        'Do you spend less than 40% of your working time at your primary workplace?',
                        textAlign: TextAlign.start,
                        style:
                            Theme.of(context).headlineSmall.override(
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
                      'A workplace is ‘temporary’ if you attend for a limited purpose or duration. Another key test is whether you spend under 40% of your working time there.',
                      textAlign: TextAlign.start,
                      style: Theme.of(context).bodyMedium.override(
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
                                  await currentUserReference!
                                      .update(createUsersRecordData(
                                    workplace: 'temporary',
                                  ));

                                  context.pushNamed(
                                      DefaultVehiclePageWidget.routeName);
                                },
                                text: 'Yes',
                                options: FFButtonOptions(
                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                  height: 54.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 0.0, 16.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: Theme.of(context).primary,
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
                                        color: Theme.of(context)
                                            .primaryText,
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
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 20.0),
                              child: FFButtonWidget(
                                onPressed: () async {
                                  await currentUserReference!
                                      .update(createUsersRecordData(
                                    workplace: 'permanent',
                                  ));

                                  context.pushNamed(
                                      DefaultVehiclePageWidget.routeName);
                                },
                                text: 'No',
                                options: FFButtonOptions(
                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                  height: 54.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 0.0, 16.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: Theme.of(context).primary,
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
                                        color: Theme.of(context)
                                            .primaryText,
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
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
