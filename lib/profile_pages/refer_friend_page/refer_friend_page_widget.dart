import '/components/navbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'refer_friend_page_model.dart';
export 'refer_friend_page_model.dart';

/// Create an input page where the user is prompted to enter their name, with
/// a progress bar at the top and a confirm button at the bottom
class ReferFriendPageWidget extends StatefulWidget {
  const ReferFriendPageWidget({super.key});

  static String routeName = 'referFriendPage';
  static String routePath = '/referFriendPage';

  @override
  State<ReferFriendPageWidget> createState() => _ReferFriendPageWidgetState();
}

class _ReferFriendPageWidgetState extends State<ReferFriendPageWidget> {
  late ReferFriendPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ReferFriendPageModel());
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
                    height: MediaQuery.sizeOf(context).height * 1.0,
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
                              'Do your mates like money too?  💵',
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
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 40.0),
                            child: Text(
                              'Share Smudger with a friend to make their life a little smoother.\n\nOr share with an enemy, so they have more money and therefore more problems.',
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
                          Builder(
                            builder: (context) => FFButtonWidget(
                              onPressed: () async {
                                await Share.share(
                                  'Stop letting HMRC keep what’s yours! Smudger makes claiming tax relief as easy as ordering a takeaway. If you’ve got receipts, we’ve got refunds (but sadly, no free poppadoms). Download the app today!',
                                  sharePositionOrigin:
                                      getWidgetBoundingBox(context),
                                );
                              },
                              text: 'Good Karma 👇',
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
                  page: 'referFriendPage',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
