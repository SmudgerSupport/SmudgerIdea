import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';

import '/auth/base_auth_user_provider.dart';

import '/main.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:ff_commons/flutter_flow/lat_lng.dart';
import 'package:ff_commons/flutter_flow/place.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'serialization_util.dart';

import '/index.dart';
import 'package:date_range_picker_marketplace_library_h3b4w8/index.dart'
    as $date_range_picker_marketplace_library_h3b4w8;

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) {
  $date_range_picker_marketplace_library_h3b4w8.initializeRoutes(
    homePageWidgetName: 'date_range_picker_marketplace_library_h3b4w8.HomePage',
    homePageWidgetPath:
        '/homePage_date-range-picker-marketplace-library-h3b4w8',
  );

  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    refreshListenable: appStateNotifier,
    navigatorKey: appNavigatorKey,
    errorBuilder: (context, state) =>
        appStateNotifier.loggedIn ? HomePageWidget() : SmudgerLoadWidget(),
    routes: [
      FFRoute(
        name: '_initialize',
        path: '/',
        builder: (context, _) =>
            appStateNotifier.loggedIn ? HomePageWidget() : SmudgerLoadWidget(),
      ),
      FFRoute(
        name: HomePageWidget.routeName,
        path: HomePageWidget.routePath,
        builder: (context, params) => HomePageWidget(),
      ),
      FFRoute(
        name: SignUpWidget.routeName,
        path: SignUpWidget.routePath,
        builder: (context, params) => SignUpWidget(),
      ),
      FFRoute(
        name: SmudgerLoadWidget.routeName,
        path: SmudgerLoadWidget.routePath,
        builder: (context, params) => SmudgerLoadWidget(),
      ),
      FFRoute(
        name: SignInWidget.routeName,
        path: SignInWidget.routePath,
        builder: (context, params) => SignInWidget(),
      ),
      FFRoute(
        name: ProfilePageWidget.routeName,
        path: ProfilePageWidget.routePath,
        builder: (context, params) => ProfilePageWidget(),
      ),
      FFRoute(
        name: FullNamePageWidget.routeName,
        path: FullNamePageWidget.routePath,
        builder: (context, params) => FullNamePageWidget(),
      ),
      FFRoute(
        name: PayePageWidget.routeName,
        path: PayePageWidget.routePath,
        builder: (context, params) => PayePageWidget(),
      ),
      FFRoute(
        name: SEworkplacePageWidget.routeName,
        path: SEworkplacePageWidget.routePath,
        builder: (context, params) => SEworkplacePageWidget(),
      ),
      FFRoute(
        name: DefaultVehiclePageWidget.routeName,
        path: DefaultVehiclePageWidget.routePath,
        builder: (context, params) => DefaultVehiclePageWidget(),
      ),
      FFRoute(
        name: PAYEworkplacePageWidget.routeName,
        path: PAYEworkplacePageWidget.routePath,
        builder: (context, params) => PAYEworkplacePageWidget(),
      ),
      FFRoute(
        name: SEcategoryPageWidget.routeName,
        path: SEcategoryPageWidget.routePath,
        builder: (context, params) => SEcategoryPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: PAYEcategoryPageWidget.routeName,
        path: PAYEcategoryPageWidget.routePath,
        builder: (context, params) => PAYEcategoryPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: EvidencePageWidget.routeName,
        path: EvidencePageWidget.routePath,
        builder: (context, params) => EvidencePageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: CostPageWidget.routeName,
        path: CostPageWidget.routePath,
        builder: (context, params) => CostPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: ExpenseDetailPageWidget.routeName,
        path: ExpenseDetailPageWidget.routePath,
        builder: (context, params) => ExpenseDetailPageWidget(
          individualExpense: params.getParam(
            'individualExpense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: PAYEtravelTypePageWidget.routeName,
        path: PAYEtravelTypePageWidget.routePath,
        builder: (context, params) => PAYEtravelTypePageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: SEtravelTypePageWidget.routeName,
        path: SEtravelTypePageWidget.routePath,
        builder: (context, params) => SEtravelTypePageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: MealCaveatPageWidget.routeName,
        path: MealCaveatPageWidget.routePath,
        builder: (context, params) => MealCaveatPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: OutOfPocketPageWidget.routeName,
        path: OutOfPocketPageWidget.routePath,
        builder: (context, params) => OutOfPocketPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: PartialCostPageWidget.routeName,
        path: PartialCostPageWidget.routePath,
        builder: (context, params) => PartialCostPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: WhollyPageWidget.routeName,
        path: WhollyPageWidget.routePath,
        builder: (context, params) => WhollyPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: JustifyPageWidget.routeName,
        path: JustifyPageWidget.routePath,
        builder: (context, params) => JustifyPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: DeductiblePageWidget.routeName,
        path: DeductiblePageWidget.routePath,
        builder: (context, params) => DeductiblePageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: NonDeductiblePageWidget.routeName,
        path: NonDeductiblePageWidget.routePath,
        builder: (context, params) => NonDeductiblePageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: MileLogPageWidget.routeName,
        path: MileLogPageWidget.routePath,
        builder: (context, params) => MileLogPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: VehicleTypePageWidget.routeName,
        path: VehicleTypePageWidget.routePath,
        builder: (context, params) => VehicleTypePageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: ProfessionalBodiesPageWidget.routeName,
        path: ProfessionalBodiesPageWidget.routePath,
        builder: (context, params) => ProfessionalBodiesPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: NotSuppliedPageWidget.routeName,
        path: NotSuppliedPageWidget.routePath,
        builder: (context, params) => NotSuppliedPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: NotVehiclePageWidget.routeName,
        path: NotVehiclePageWidget.routePath,
        builder: (context, params) => NotVehiclePageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: DualUsePageWidget.routeName,
        path: DualUsePageWidget.routePath,
        builder: (context, params) => DualUsePageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: DualUsePercentPageWidget.routeName,
        path: DualUsePercentPageWidget.routePath,
        builder: (context, params) => DualUsePercentPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: EquipmentCaveatPageWidget.routeName,
        path: EquipmentCaveatPageWidget.routePath,
        builder: (context, params) => EquipmentCaveatPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: TaxBracketPageWidget.routeName,
        path: TaxBracketPageWidget.routePath,
        builder: (context, params) => TaxBracketPageWidget(),
      ),
      FFRoute(
        name: NotPPEPageWidget.routeName,
        path: NotPPEPageWidget.routePath,
        builder: (context, params) => NotPPEPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: NotEverydayPageWidget.routeName,
        path: NotEverydayPageWidget.routePath,
        builder: (context, params) => NotEverydayPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: CleaningPageWidget.routeName,
        path: CleaningPageWidget.routePath,
        builder: (context, params) => CleaningPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: FreeServicePageWidget.routeName,
        path: FreeServicePageWidget.routePath,
        builder: (context, params) => FreeServicePageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: WfhTimePageWidget.routeName,
        path: WfhTimePageWidget.routePath,
        builder: (context, params) => WfhTimePageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: WfhMandatePageWidget.routeName,
        path: WfhMandatePageWidget.routePath,
        builder: (context, params) => WfhMandatePageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: EducationRelevancyPageWidget.routeName,
        path: EducationRelevancyPageWidget.routePath,
        builder: (context, params) => EducationRelevancyPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: EducationTypePageWidget.routeName,
        path: EducationTypePageWidget.routePath,
        builder: (context, params) => EducationTypePageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: InsuranceTypePageWidget.routeName,
        path: InsuranceTypePageWidget.routePath,
        builder: (context, params) => InsuranceTypePageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: InsurancePercentPageWidget.routeName,
        path: InsurancePercentPageWidget.routePath,
        builder: (context, params) => InsurancePercentPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: PremisesTypePageWidget.routeName,
        path: PremisesTypePageWidget.routePath,
        builder: (context, params) => PremisesTypePageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: PremisesBusinessPageWidget.routeName,
        path: PremisesBusinessPageWidget.routePath,
        builder: (context, params) => PremisesBusinessPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: PremisesOperationsPageWidget.routeName,
        path: PremisesOperationsPageWidget.routePath,
        builder: (context, params) => PremisesOperationsPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: ExpensesPageWidget.routeName,
        path: ExpensesPageWidget.routePath,
        builder: (context, params) => ExpensesPageWidget(),
      ),
      FFRoute(
        name: StatsPageWidget.routeName,
        path: StatsPageWidget.routePath,
        builder: (context, params) => StatsPageWidget(),
      ),
      FFRoute(
        name: NewExpenseLoadWidget.routeName,
        path: NewExpenseLoadWidget.routePath,
        builder: (context, params) => NewExpenseLoadWidget(),
      ),
      FFRoute(
        name: AccountSettingsPageWidget.routeName,
        path: AccountSettingsPageWidget.routePath,
        builder: (context, params) => AccountSettingsPageWidget(),
      ),
      FFRoute(
        name: DefaultVehicleProfilePageWidget.routeName,
        path: DefaultVehicleProfilePageWidget.routePath,
        builder: (context, params) => DefaultVehicleProfilePageWidget(),
      ),
      FFRoute(
        name: FullNameProfilePageWidget.routeName,
        path: FullNameProfilePageWidget.routePath,
        builder: (context, params) => FullNameProfilePageWidget(),
      ),
      FFRoute(
        name: PayeProfilePageWidget.routeName,
        path: PayeProfilePageWidget.routePath,
        builder: (context, params) => PayeProfilePageWidget(),
      ),
      FFRoute(
        name: PAYEworkplaceProfilePageWidget.routeName,
        path: PAYEworkplaceProfilePageWidget.routePath,
        builder: (context, params) => PAYEworkplaceProfilePageWidget(),
      ),
      FFRoute(
        name: SEworkplaceProfilePageWidget.routeName,
        path: SEworkplaceProfilePageWidget.routePath,
        builder: (context, params) => SEworkplaceProfilePageWidget(),
      ),
      FFRoute(
        name: TaxBracketProfilePageWidget.routeName,
        path: TaxBracketProfilePageWidget.routePath,
        builder: (context, params) => TaxBracketProfilePageWidget(),
      ),
      FFRoute(
        name: PrivacySecurityPageWidget.routeName,
        path: PrivacySecurityPageWidget.routePath,
        builder: (context, params) => PrivacySecurityPageWidget(),
      ),
      FFRoute(
        name: NewPasswordProfilePageWidget.routeName,
        path: NewPasswordProfilePageWidget.routePath,
        builder: (context, params) => NewPasswordProfilePageWidget(),
      ),
      FFRoute(
        name: PrivacyPolicyPageWidget.routeName,
        path: PrivacyPolicyPageWidget.routePath,
        builder: (context, params) => PrivacyPolicyPageWidget(),
      ),
      FFRoute(
        name: ReferFriendPageWidget.routeName,
        path: ReferFriendPageWidget.routePath,
        builder: (context, params) => ReferFriendPageWidget(),
      ),
      FFRoute(
        name: ResetPasswordWidget.routeName,
        path: ResetPasswordWidget.routePath,
        builder: (context, params) => ResetPasswordWidget(),
      ),
      FFRoute(
        name: WfhDatesPageWidget.routeName,
        path: WfhDatesPageWidget.routePath,
        builder: (context, params) => WfhDatesPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: WfhExpenseTypePageWidget.routeName,
        path: WfhExpenseTypePageWidget.routePath,
        builder: (context, params) => WfhExpenseTypePageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: WfhExpenseUsagePageWidget.routeName,
        path: WfhExpenseUsagePageWidget.routePath,
        builder: (context, params) => WfhExpenseUsagePageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: TermsPageWidget.routeName,
        path: TermsPageWidget.routePath,
        builder: (context, params) => TermsPageWidget(),
      ),
      FFRoute(
        name: TermsPolicyPageWidget.routeName,
        path: TermsPolicyPageWidget.routePath,
        builder: (context, params) => TermsPolicyPageWidget(),
      ),
      FFRoute(
        name: TravelDeductionsPageWidget.routeName,
        path: TravelDeductionsPageWidget.routePath,
        builder: (context, params) => TravelDeductionsPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: MonthlyReimbursementWidget.routeName,
        path: MonthlyReimbursementWidget.routePath,
        builder: (context, params) => MonthlyReimbursementWidget(),
      ),
      FFRoute(
        name: MonthlyReimbursementProfilePageWidget.routeName,
        path: MonthlyReimbursementProfilePageWidget.routePath,
        builder: (context, params) => MonthlyReimbursementProfilePageWidget(),
      ),
      FFRoute(
        name: DeductibleJustifyPageWidget.routeName,
        path: DeductibleJustifyPageWidget.routePath,
        builder: (context, params) => DeductibleJustifyPageWidget(
          expense: params.getParam(
            'expense',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'expenses'],
          ),
        ),
      ),
      FFRoute(
        name: WorkplaceCheckPage1Widget.routeName,
        path: WorkplaceCheckPage1Widget.routePath,
        builder: (context, params) => WorkplaceCheckPage1Widget(),
      ),
      FFRoute(
        name: WorkplaceCheckPage2Widget.routeName,
        path: WorkplaceCheckPage2Widget.routePath,
        builder: (context, params) => WorkplaceCheckPage2Widget(),
      ),
      FFRoute(
        name: WorkplaceCheckPage3Widget.routeName,
        path: WorkplaceCheckPage3Widget.routePath,
        builder: (context, params) => WorkplaceCheckPage3Widget(),
      ),
      FFRoute(
        name: WorkplaceCheckProfilePage1Widget.routeName,
        path: WorkplaceCheckProfilePage1Widget.routePath,
        builder: (context, params) => WorkplaceCheckProfilePage1Widget(),
      ),
      FFRoute(
        name: WorkplaceCheckProfilePage2Widget.routeName,
        path: WorkplaceCheckProfilePage2Widget.routePath,
        builder: (context, params) => WorkplaceCheckProfilePage2Widget(),
      ),
      FFRoute(
        name: WorkplaceCheckProfilePage3Widget.routeName,
        path: WorkplaceCheckProfilePage3Widget.routePath,
        builder: (context, params) => WorkplaceCheckProfilePage3Widget(),
      ),
      FFRoute(
        name: $date_range_picker_marketplace_library_h3b4w8
            .HomePageWidget.routeName,
        path: $date_range_picker_marketplace_library_h3b4w8
            .HomePageWidget.routePath,
        builder: (context, params) =>
            $date_range_picker_marketplace_library_h3b4w8.HomePageWidget(),
      )
    ].map((r) => r.toRoute(appStateNotifier)).toList(),
  );
}

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/smudgerLoad';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Container(
                  color: Colors.transparent,
                  child: Image.asset(
                    'assets/images/Screenshot_2025-09-11_at_12.31.15.png',
                    fit: BoxFit.cover,
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
