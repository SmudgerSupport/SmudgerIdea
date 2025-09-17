import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/revenue_cat_util.dart' as revenue_cat;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'subscribe_pop_up_model.dart';
export 'subscribe_pop_up_model.dart';

class SubscribePopUpWidget extends StatefulWidget {
  const SubscribePopUpWidget({super.key});

  @override
  State<SubscribePopUpWidget> createState() => _SubscribePopUpWidgetState();
}

class _SubscribePopUpWidgetState extends State<SubscribePopUpWidget> {
  late SubscribePopUpModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SubscribePopUpModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(35.0, 0.0, 35.0, 0.0),
        child: Container(
          width: MediaQuery.sizeOf(context).width * 1.0,
          decoration: BoxDecoration(
            color: Theme.of(context).secondaryBackground,
            borderRadius: BorderRadius.circular(14.0),
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 30.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 10.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          Navigator.pop(context);
                        },
                        child: Icon(
                          Icons.clear_rounded,
                          color: Theme.of(context).primaryText,
                          size: 24.0,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 10.0),
                  child: Container(
                    decoration: BoxDecoration(),
                    child: Text(
                      'Unlock Smarter Expense Keeping Today!',
                      style: Theme.of(context).titleSmall.override(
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
                ),
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 20.0),
                  child: Container(
                    decoration: BoxDecoration(),
                    child: Text(
                      'Keep your expenses organised, your mileage logged, and put more money back in your pocket.',
                      style: Theme.of(context).labelSmall.override(
                            font: GoogleFonts.openSans(
                              fontWeight: Theme.of(context)
                                  .labelSmall
                                  .fontWeight,
                              fontStyle: Theme.of(context)
                                  .labelSmall
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: Theme.of(context)
                                .labelSmall
                                .fontWeight,
                            fontStyle: Theme.of(context)
                                .labelSmall
                                .fontStyle,
                          ),
                    ),
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 20.0),
                  child: FFButtonWidget(
                    onPressed: () async {
                      _model.purchaseSuccess =
                          await revenue_cat.purchasePackage(revenue_cat
                              .offerings!.current!.monthly!.identifier);
                      if (_model.purchaseSuccess!) {
                        context.safePop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Purchase Success!',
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
                            ),
                            duration: Duration(milliseconds: 4000),
                            backgroundColor:
                                Theme.of(context).secondary,
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Purchase Unsuccessful...',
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
                            ),
                            duration: Duration(milliseconds: 4000),
                            backgroundColor:
                                Theme.of(context).secondary,
                          ),
                        );
                      }

                      safeSetState(() {});
                    },
                    text: 'Start your Free Trial',
                    options: FFButtonOptions(
                      width: MediaQuery.sizeOf(context).width * 1.0,
                      height: 54.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: Theme.of(context).primaryText,
                      textStyle:
                          Theme.of(context).titleSmall.override(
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
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                  child: Container(
                    decoration: BoxDecoration(),
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        await revenue_cat.restorePurchases();
                        Navigator.pop(context);
                      },
                      child: Text(
                        'Restore Purchases',
                        style: Theme.of(context).labelSmall.override(
                              font: GoogleFonts.openSans(
                                fontWeight: Theme.of(context)
                                    .labelSmall
                                    .fontWeight,
                                fontStyle: Theme.of(context)
                                    .labelSmall
                                    .fontStyle,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: Theme.of(context)
                                  .labelSmall
                                  .fontWeight,
                              fontStyle: Theme.of(context)
                                  .labelSmall
                                  .fontStyle,
                            ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
