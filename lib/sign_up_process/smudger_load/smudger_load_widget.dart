import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'smudger_load_model.dart';
export 'smudger_load_model.dart';

class SmudgerLoadWidget extends StatefulWidget {
  const SmudgerLoadWidget({super.key});

  static String routeName = 'smudgerLoad';
  static String routePath = '/smudgerLoad';

  @override
  State<SmudgerLoadWidget> createState() => _SmudgerLoadWidgetState();
}

class _SmudgerLoadWidgetState extends State<SmudgerLoadWidget> {
  late SmudgerLoadModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SmudgerLoadModel());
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
        backgroundColor: Theme.of(context).primaryText,
        body: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(40.0, 0.0, 40.0, 0.0),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 20.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Image.asset(
                      'assets/images/Smudge_Logo_Light.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 40.0),
                child: Text(
                  'PAYE Expenses. Made Easy',
                  style: Theme.of(context).titleLarge.override(
                        font: GoogleFonts.openSans(
                          fontWeight: Theme.of(context)
                              .titleLarge
                              .fontWeight,
                          fontStyle:
                              Theme.of(context).titleLarge.fontStyle,
                        ),
                        color: Theme.of(context).secondaryBackground,
                        letterSpacing: 0.0,
                        fontWeight:
                            Theme.of(context).titleLarge.fontWeight,
                        fontStyle:
                            Theme.of(context).titleLarge.fontStyle,
                      ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 20.0),
                child: FFButtonWidget(
                  onPressed: () async {
                    context.pushNamed(SignInWidget.routeName);
                  },
                  text: 'Login',
                  options: FFButtonOptions(
                    width: MediaQuery.sizeOf(context).width * 1.0,
                    height: 54.0,
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: Theme.of(context).primaryBackground,
                    textStyle: Theme.of(context).titleSmall.override(
                          font: GoogleFonts.openSans(
                            fontWeight: Theme.of(context)
                                .titleSmall
                                .fontWeight,
                            fontStyle: Theme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                          color: Theme.of(context).primaryText,
                          letterSpacing: 0.0,
                          fontWeight: Theme.of(context)
                              .titleSmall
                              .fontWeight,
                          fontStyle:
                              Theme.of(context).titleSmall.fontStyle,
                        ),
                    elevation: 0.0,
                    borderRadius: BorderRadius.circular(14.0),
                  ),
                ),
              ),
              FFButtonWidget(
                onPressed: () async {
                  context.pushNamed(SignUpWidget.routeName);
                },
                text: 'Create Account',
                options: FFButtonOptions(
                  width: MediaQuery.sizeOf(context).width * 1.0,
                  height: 54.0,
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  iconPadding:
                      EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                  color: Theme.of(context).primaryBackground,
                  textStyle: Theme.of(context).titleSmall.override(
                        font: GoogleFonts.openSans(
                          fontWeight: Theme.of(context)
                              .titleSmall
                              .fontWeight,
                          fontStyle:
                              Theme.of(context).titleSmall.fontStyle,
                        ),
                        color: Theme.of(context).primaryText,
                        letterSpacing: 0.0,
                        fontWeight:
                            Theme.of(context).titleSmall.fontWeight,
                        fontStyle:
                            Theme.of(context).titleSmall.fontStyle,
                      ),
                  elevation: 0.0,
                  borderRadius: BorderRadius.circular(14.0),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
