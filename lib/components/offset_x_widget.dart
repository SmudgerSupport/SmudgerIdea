import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'dart:ui';
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'offset_x_model.dart';
export 'offset_x_model.dart';

class OffsetXWidget extends StatefulWidget {
  const OffsetXWidget({
    super.key,
    this.parameter1,
    this.parameter2,
    this.parameter3,
    this.parameter4,
    this.parameter5,
    this.deductible,
  });

  final String? parameter1;
  final String? parameter2;
  final String? parameter3;
  final String? parameter4;
  final DocumentReference? parameter5;
  final bool? deductible;

  @override
  State<OffsetXWidget> createState() => _OffsetXWidgetState();
}

class _OffsetXWidgetState extends State<OffsetXWidget>
    with TickerProviderStateMixin {
  late OffsetXModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OffsetXModel());

    animationsMap.addAll({
      'containerOnActionTriggerAnimation': AnimationInfo(
        trigger: AnimationTrigger.onActionTrigger,
        applyInitialState: true,
        effectsBuilder: null,
      ),
    });
    setupAnimations(
      animationsMap.values.where((anim) =>
          anim.trigger == AnimationTrigger.onActionTrigger ||
          !anim.applyInitialState),
      this,
    );
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 10.0),
          child: Container(
            height: 54.0,
            decoration: BoxDecoration(),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(
                  Icons.delete_rounded,
                  color: Color(0xFF9E0000),
                  size: 24.0,
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 10.0),
          child: GestureDetector(
            onTap: () async {
              context.pushNamed(
                ExpenseDetailPageWidget.routeName,
                queryParameters: {
                  'individualExpense': serializeParam(
                    widget!.parameter5,
                    ParamType.DocumentReference,
                  ),
                }.withoutNulls,
              );
            },
            onHorizontalDragEnd: (details) async {
              if (_model.offsetX > 80.0) {
                var confirmDialogResponse = await showDialog<bool>(
                      context: context,
                      builder: (alertDialogContext) {
                        return AlertDialog(
                          title: Text('Delete This Expense?'),
                          content: Text(
                              'We\'ll delete this from our files permenantly. This action cannot be undone.'),
                          actions: [
                            TextButton(
                              onPressed: () =>
                                  Navigator.pop(alertDialogContext, false),
                              child: Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () =>
                                  Navigator.pop(alertDialogContext, true),
                              child: Text('Confirm'),
                            ),
                          ],
                        );
                      },
                    ) ??
                    false;
                if (confirmDialogResponse) {
                  await widget!.parameter5!.delete();
                }
              } else {
                if (animationsMap['containerOnActionTriggerAnimation'] !=
                    null) {
                  await animationsMap['containerOnActionTriggerAnimation']!
                      .controller
                      .forward(from: 0.0)
                      .whenComplete(
                          animationsMap['containerOnActionTriggerAnimation']!
                              .controller
                              .reverse);
                }
              }

              _model.offsetX = 0.0;
              safeSetState(() {});
            },
            onHorizontalDragUpdate: (details) async {
              _model.offsetX = (double var1, double var2) {
                return var1 = var1 + var2;
              }(details.delta.dx, _model.offsetX);
              safeSetState(() {});
              if (details.delta.dx > 0.0) {
                if (animationsMap['containerOnActionTriggerAnimation'] !=
                    null) {
                  await animationsMap['containerOnActionTriggerAnimation']!
                      .controller
                      .forward(from: 0.0);
                }
              }
              if (details.delta.dx < 0.0) {
                if (animationsMap['containerOnActionTriggerAnimation'] !=
                    null) {
                  animationsMap['containerOnActionTriggerAnimation']!
                      .controller
                      .reset();
                }
              }
            },
            child: Container(
              height: 54.0,
              decoration: BoxDecoration(
                color: Theme.of(context).primary,
                borderRadius: BorderRadius.circular(14.0),
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 16.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 10.0, 0.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 10.0, 0.0),
                              child: Text(
                                () {
                                  if (widget!.parameter1 == 'meal') {
                                    return '🍔';
                                  } else if (widget!.parameter1 == 'travel') {
                                    return '🚗';
                                  } else if (widget!.parameter1 ==
                                      'subscription') {
                                    return '🪪';
                                  } else if (widget!.parameter1 ==
                                      'equipment') {
                                    return '🛠️';
                                  } else if (widget!.parameter1 == 'clothing') {
                                    return '👔';
                                  } else if (widget!.parameter1 ==
                                      'workFromHome') {
                                    return '🏠';
                                  } else if (widget!.parameter1 ==
                                      'education') {
                                    return '🎓';
                                  } else if (widget!.parameter1 == 'health') {
                                    return '💪';
                                  } else if (widget!.parameter1 == 'hotels') {
                                    return '🧳';
                                  } else if (widget!.parameter1 ==
                                      'insurance') {
                                    return '💸';
                                  } else if (widget!.parameter1 == 'premises') {
                                    return '🏢';
                                  } else {
                                    return '🧩';
                                  }
                                }(),
                                style: Theme.of(context)
                                    .headlineMedium
                                    .override(
                                      font: GoogleFonts.openSans(
                                        fontWeight: Theme.of(context)
                                            .headlineMedium
                                            .fontWeight,
                                        fontStyle: Theme.of(context)
                                            .headlineMedium
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: Theme.of(context)
                                          .headlineMedium
                                          .fontWeight,
                                      fontStyle: Theme.of(context)
                                          .headlineMedium
                                          .fontStyle,
                                    ),
                              ),
                            ),
                            Flexible(
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget!.parameter2 != null &&
                                            widget!.parameter2 != ''
                                        ? widget!.parameter2!
                                        : widget!.parameter1!,
                                    maxLines: 1,
                                    style: Theme.of(context)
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
                                  ),
                                  Text(
                                    widget!.parameter3!,
                                    maxLines: 1,
                                    style: Theme.of(context)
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
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Text(
                            widget!.parameter4!,
                            maxLines: 1,
                            style: Theme.of(context)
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
                                  letterSpacing: 0.0,
                                  fontWeight: Theme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: Theme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                          ),
                        ),
                        if (!widget!.deductible!)
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                10.0, 0.0, 0.0, 0.0),
                            child: Icon(
                              Icons.cancel_rounded,
                              color: Theme.of(context).primaryText,
                              size: 18.0,
                            ),
                          ),
                        if (widget!.deductible ?? true)
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                10.0, 0.0, 0.0, 0.0),
                            child: Icon(
                              Icons.check_circle_rounded,
                              color: Theme.of(context).tertiary,
                              size: 18.0,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ).animateOnActionTrigger(
            animationsMap['containerOnActionTriggerAnimation']!,
            effects: [
              MoveEffect(
                curve: Curves.easeInOut,
                delay: 0.0.ms,
                duration: 0.0.ms,
                begin: Offset(0.0, 0.0),
                end: Offset(_model.offsetX, 0.0),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
