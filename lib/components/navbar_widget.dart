import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/subscribe_pop_up_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:async';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/revenue_cat_util.dart' as revenue_cat;
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'navbar_model.dart';
export 'navbar_model.dart';

class NavbarWidget extends StatefulWidget {
  const NavbarWidget({
    super.key,
    required this.page,
  });

  final String? page;

  @override
  State<NavbarWidget> createState() => _NavbarWidgetState();
}

class _NavbarWidgetState extends State<NavbarWidget> {
  late NavbarModel _model;

  late StreamSubscription<bool> _keyboardVisibilitySubscription;
  bool _isKeyboardVisible = false;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NavbarModel());

    if (!isWeb) {
      _keyboardVisibilitySubscription =
          KeyboardVisibilityController().onChange.listen((bool visible) {
        safeSetState(() {
          _isKeyboardVisible = visible;
        });
      });
    }
  }

  @override
  void dispose() {
    _model.maybeDispose();

    if (!isWeb) {
      _keyboardVisibilitySubscription.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: !(isWeb
          ? MediaQuery.viewInsetsOf(context).bottom > 0
          : _isKeyboardVisible),
      child: Align(
        alignment: AlignmentDirectional(0.0, 1.0),
        child: Container(
          width: double.infinity,
          height: 100.0,
          decoration: BoxDecoration(
            color: Theme.of(context).secondaryBackground,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(0.0),
              bottomRight: Radius.circular(0.0),
              topLeft: Radius.circular(14.0),
              topRight: Radius.circular(14.0),
            ),
          ),
          child: Align(
            alignment: AlignmentDirectional(0.0, -1.0),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
              child: Stack(
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(30.0, 0.0, 30.0, 0.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            context.pushNamed(HomePageWidget.routeName);
                          },
                          child: Container(
                            decoration: BoxDecoration(),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  10.0, 10.0, 10.0, 10.0),
                              child: Icon(
                                Icons.home_rounded,
                                color: widget!.page == 'homePage'
                                    ? Color(0xFF111111)
                                    : Color(0xFF878785),
                                size: widget!.page == 'homePage' ? 24.0 : 20.0,
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            context.pushNamed(ExpensesPageWidget.routeName);
                          },
                          child: Container(
                            decoration: BoxDecoration(),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  10.0, 10.0, 10.0, 10.0),
                              child: Icon(
                                Icons.folder_rounded,
                                color: widget!.page == 'expensesPage'
                                    ? Color(0xFF111111)
                                    : Color(0xFF878785),
                                size: widget!.page == 'expensesPage'
                                    ? 24.0
                                    : 20.0,
                              ),
                            ),
                          ),
                        ),
                        Builder(
                          builder: (context) => InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              final isEntitled =
                                  await revenue_cat.isEntitled('smudgerpro') ??
                                      false;
                              if (!isEntitled) {
                                await revenue_cat.loadOfferings();
                              }

                              if (isEntitled) {
                                var expensesRecordReference =
                                    ExpensesRecord.createDoc(
                                        currentUserReference!);
                                await expensesRecordReference.set({
                                  ...createExpensesRecordData(
                                    expenseDate: getCurrentTimestamp,
                                    expenseReference:
                                        functions.generateExpenseReference(),
                                  ),
                                  ...mapToFirestore(
                                    {
                                      'created_at':
                                          FieldValue.serverTimestamp(),
                                    },
                                  ),
                                });
                                _model.expense =
                                    ExpensesRecord.getDocumentFromData({
                                  ...createExpensesRecordData(
                                    expenseDate: getCurrentTimestamp,
                                    expenseReference:
                                        functions.generateExpenseReference(),
                                  ),
                                  ...mapToFirestore(
                                    {
                                      'created_at': DateTime.now(),
                                    },
                                  ),
                                }, expensesRecordReference);
                                if (valueOrDefault<bool>(
                                    currentUserDocument?.paye, false)) {
                                  context.pushNamed(
                                    PAYEcategoryPageWidget.routeName,
                                    queryParameters: {
                                      'expense': serializeParam(
                                        _model.expense?.reference,
                                        ParamType.DocumentReference,
                                      ),
                                    }.withoutNulls,
                                  );
                                } else {
                                  context.pushNamed(
                                    SEcategoryPageWidget.routeName,
                                    queryParameters: {
                                      'expense': serializeParam(
                                        _model.expense?.reference,
                                        ParamType.DocumentReference,
                                      ),
                                    }.withoutNulls,
                                  );
                                }
                              } else {
                                await showDialog(
                                  context: context,
                                  builder: (dialogContext) {
                                    return Dialog(
                                      elevation: 0,
                                      insetPadding: EdgeInsets.zero,
                                      backgroundColor: Colors.transparent,
                                      alignment: AlignmentDirectional(0.0, 0.0)
                                          .resolve(Directionality.of(context)),
                                      child: SubscribePopUpWidget(),
                                    );
                                  },
                                );
                              }

                              safeSetState(() {});
                            },
                            child: Container(
                              decoration: BoxDecoration(),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    10.0, 10.0, 10.0, 10.0),
                                child: Icon(
                                  Icons.add_circle_rounded,
                                  color: (widget!.page == 'SEcategoryPage') ||
                                          (widget!.page == 'PAYEcategoryPage')
                                      ? Color(0xFF111111)
                                      : Color(0xFF878785),
                                  size: (widget!.page == 'PAYEcategoryPage') ||
                                          (widget!.page == 'SEcategoryPage')
                                      ? 24.0
                                      : 20.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            context.pushNamed(StatsPageWidget.routeName);
                          },
                          child: Container(
                            decoration: BoxDecoration(),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  10.0, 10.0, 10.0, 10.0),
                              child: Icon(
                                Icons.help_center,
                                color: widget!.page == 'statsPage'
                                    ? Color(0xFF111111)
                                    : Color(0xFF878785),
                                size: widget!.page == 'statsPage' ? 25.0 : 21.0,
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            context.pushNamed(ProfilePageWidget.routeName);
                          },
                          child: Container(
                            decoration: BoxDecoration(),
                            child: Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Icon(
                                Icons.person_rounded,
                                color: widget!.page == 'profilePage'
                                    ? Color(0xFF111111)
                                    : Color(0xFF878785),
                                size:
                                    widget!.page == 'profilePage' ? 26.0 : 22.0,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
