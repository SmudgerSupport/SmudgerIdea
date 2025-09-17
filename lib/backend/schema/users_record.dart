import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "full_name" field.
  String? _fullName;
  String get fullName => _fullName ?? '';
  bool hasFullName() => _fullName != null;

  // "paye" field.
  bool? _paye;
  bool get paye => _paye ?? false;
  bool hasPaye() => _paye != null;

  // "self_employed" field.
  bool? _selfEmployed;
  bool get selfEmployed => _selfEmployed ?? false;
  bool hasSelfEmployed() => _selfEmployed != null;

  // "industry" field.
  String? _industry;
  String get industry => _industry ?? '';
  bool hasIndustry() => _industry != null;

  // "job" field.
  String? _job;
  String get job => _job ?? '';
  bool hasJob() => _job != null;

  // "workplace" field.
  String? _workplace;
  String get workplace => _workplace ?? '';
  bool hasWorkplace() => _workplace != null;

  // "default_vehicle" field.
  String? _defaultVehicle;
  String get defaultVehicle => _defaultVehicle ?? '';
  bool hasDefaultVehicle() => _defaultVehicle != null;

  // "professional_bodies" field.
  List<String>? _professionalBodies;
  List<String> get professionalBodies => _professionalBodies ?? const [];
  bool hasProfessionalBodies() => _professionalBodies != null;

  // "mandate_wfh" field.
  bool? _mandateWfh;
  bool get mandateWfh => _mandateWfh ?? false;
  bool hasMandateWfh() => _mandateWfh != null;

  // "hmrc_auth" field.
  bool? _hmrcAuth;
  bool get hmrcAuth => _hmrcAuth ?? false;
  bool hasHmrcAuth() => _hmrcAuth != null;

  // "first_name" field.
  String? _firstName;
  String get firstName => _firstName ?? '';
  bool hasFirstName() => _firstName != null;

  // "surname" field.
  String? _surname;
  String get surname => _surname ?? '';
  bool hasSurname() => _surname != null;

  // "total_refund_estimate" field.
  double? _totalRefundEstimate;
  double get totalRefundEstimate => _totalRefundEstimate ?? 0.0;
  bool hasTotalRefundEstimate() => _totalRefundEstimate != null;

  // "total_deductible" field.
  double? _totalDeductible;
  double get totalDeductible => _totalDeductible ?? 0.0;
  bool hasTotalDeductible() => _totalDeductible != null;

  // "total_non_deductible" field.
  double? _totalNonDeductible;
  double get totalNonDeductible => _totalNonDeductible ?? 0.0;
  bool hasTotalNonDeductible() => _totalNonDeductible != null;

  // "total_costs" field.
  double? _totalCosts;
  double get totalCosts => _totalCosts ?? 0.0;
  bool hasTotalCosts() => _totalCosts != null;

  // "nation" field.
  String? _nation;
  String get nation => _nation ?? '';
  bool hasNation() => _nation != null;

  // "tax_bracket" field.
  int? _taxBracket;
  int get taxBracket => _taxBracket ?? 0;
  bool hasTaxBracket() => _taxBracket != null;

  // "total_car_miles" field.
  int? _totalCarMiles;
  int get totalCarMiles => _totalCarMiles ?? 0;
  bool hasTotalCarMiles() => _totalCarMiles != null;

  // "expenses_number" field.
  int? _expensesNumber;
  int get expensesNumber => _expensesNumber ?? 0;
  bool hasExpensesNumber() => _expensesNumber != null;

  // "reset_car_miles" field.
  DateTime? _resetCarMiles;
  DateTime? get resetCarMiles => _resetCarMiles;
  bool hasResetCarMiles() => _resetCarMiles != null;

  // "privacyPolicyAndTermsOfService" field.
  bool? _privacyPolicyAndTermsOfService;
  bool get privacyPolicyAndTermsOfService =>
      _privacyPolicyAndTermsOfService ?? false;
  bool hasPrivacyPolicyAndTermsOfService() =>
      _privacyPolicyAndTermsOfService != null;

  // "privacyPolicyAndTermsOfServiceDate" field.
  DateTime? _privacyPolicyAndTermsOfServiceDate;
  DateTime? get privacyPolicyAndTermsOfServiceDate =>
      _privacyPolicyAndTermsOfServiceDate;
  bool hasPrivacyPolicyAndTermsOfServiceDate() =>
      _privacyPolicyAndTermsOfServiceDate != null;

  // "monthlyReimbursementWorkplaceTravel" field.
  bool? _monthlyReimbursementWorkplaceTravel;
  bool get monthlyReimbursementWorkplaceTravel =>
      _monthlyReimbursementWorkplaceTravel ?? false;
  bool hasMonthlyReimbursementWorkplaceTravel() =>
      _monthlyReimbursementWorkplaceTravel != null;

  // "monthlyReimbursementHomeTravel" field.
  bool? _monthlyReimbursementHomeTravel;
  bool get monthlyReimbursementHomeTravel =>
      _monthlyReimbursementHomeTravel ?? false;
  bool hasMonthlyReimbursementHomeTravel() =>
      _monthlyReimbursementHomeTravel != null;

  // "MonthlyReimbursementAmount" field.
  double? _monthlyReimbursementAmount;
  double get monthlyReimbursementAmount => _monthlyReimbursementAmount ?? 0.0;
  bool hasMonthlyReimbursementAmount() => _monthlyReimbursementAmount != null;

  // "MonthlyReimbursementRemaining" field.
  double? _monthlyReimbursementRemaining;
  double get monthlyReimbursementRemaining =>
      _monthlyReimbursementRemaining ?? 0.0;
  bool hasMonthlyReimbursementRemaining() =>
      _monthlyReimbursementRemaining != null;

  // "MonthlyReimbursementReset" field.
  DateTime? _monthlyReimbursementReset;
  DateTime? get monthlyReimbursementReset => _monthlyReimbursementReset;
  bool hasMonthlyReimbursementReset() => _monthlyReimbursementReset != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _fullName = snapshotData['full_name'] as String?;
    _paye = snapshotData['paye'] as bool?;
    _selfEmployed = snapshotData['self_employed'] as bool?;
    _industry = snapshotData['industry'] as String?;
    _job = snapshotData['job'] as String?;
    _workplace = snapshotData['workplace'] as String?;
    _defaultVehicle = snapshotData['default_vehicle'] as String?;
    _professionalBodies = getDataList(snapshotData['professional_bodies']);
    _mandateWfh = snapshotData['mandate_wfh'] as bool?;
    _hmrcAuth = snapshotData['hmrc_auth'] as bool?;
    _firstName = snapshotData['first_name'] as String?;
    _surname = snapshotData['surname'] as String?;
    _totalRefundEstimate =
        castToType<double>(snapshotData['total_refund_estimate']);
    _totalDeductible = castToType<double>(snapshotData['total_deductible']);
    _totalNonDeductible =
        castToType<double>(snapshotData['total_non_deductible']);
    _totalCosts = castToType<double>(snapshotData['total_costs']);
    _nation = snapshotData['nation'] as String?;
    _taxBracket = castToType<int>(snapshotData['tax_bracket']);
    _totalCarMiles = castToType<int>(snapshotData['total_car_miles']);
    _expensesNumber = castToType<int>(snapshotData['expenses_number']);
    _resetCarMiles = snapshotData['reset_car_miles'] as DateTime?;
    _privacyPolicyAndTermsOfService =
        snapshotData['privacyPolicyAndTermsOfService'] as bool?;
    _privacyPolicyAndTermsOfServiceDate =
        snapshotData['privacyPolicyAndTermsOfServiceDate'] as DateTime?;
    _monthlyReimbursementWorkplaceTravel =
        snapshotData['monthlyReimbursementWorkplaceTravel'] as bool?;
    _monthlyReimbursementHomeTravel =
        snapshotData['monthlyReimbursementHomeTravel'] as bool?;
    _monthlyReimbursementAmount =
        castToType<double>(snapshotData['MonthlyReimbursementAmount']);
    _monthlyReimbursementRemaining =
        castToType<double>(snapshotData['MonthlyReimbursementRemaining']);
    _monthlyReimbursementReset =
        snapshotData['MonthlyReimbursementReset'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? displayName,
  String? fullName,
  bool? paye,
  bool? selfEmployed,
  String? industry,
  String? job,
  String? workplace,
  String? defaultVehicle,
  bool? mandateWfh,
  bool? hmrcAuth,
  String? firstName,
  String? surname,
  double? totalRefundEstimate,
  double? totalDeductible,
  double? totalNonDeductible,
  double? totalCosts,
  String? nation,
  int? taxBracket,
  int? totalCarMiles,
  int? expensesNumber,
  DateTime? resetCarMiles,
  bool? privacyPolicyAndTermsOfService,
  DateTime? privacyPolicyAndTermsOfServiceDate,
  bool? monthlyReimbursementWorkplaceTravel,
  bool? monthlyReimbursementHomeTravel,
  double? monthlyReimbursementAmount,
  double? monthlyReimbursementRemaining,
  DateTime? monthlyReimbursementReset,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'display_name': displayName,
      'full_name': fullName,
      'paye': paye,
      'self_employed': selfEmployed,
      'industry': industry,
      'job': job,
      'workplace': workplace,
      'default_vehicle': defaultVehicle,
      'mandate_wfh': mandateWfh,
      'hmrc_auth': hmrcAuth,
      'first_name': firstName,
      'surname': surname,
      'total_refund_estimate': totalRefundEstimate,
      'total_deductible': totalDeductible,
      'total_non_deductible': totalNonDeductible,
      'total_costs': totalCosts,
      'nation': nation,
      'tax_bracket': taxBracket,
      'total_car_miles': totalCarMiles,
      'expenses_number': expensesNumber,
      'reset_car_miles': resetCarMiles,
      'privacyPolicyAndTermsOfService': privacyPolicyAndTermsOfService,
      'privacyPolicyAndTermsOfServiceDate': privacyPolicyAndTermsOfServiceDate,
      'monthlyReimbursementWorkplaceTravel':
          monthlyReimbursementWorkplaceTravel,
      'monthlyReimbursementHomeTravel': monthlyReimbursementHomeTravel,
      'MonthlyReimbursementAmount': monthlyReimbursementAmount,
      'MonthlyReimbursementRemaining': monthlyReimbursementRemaining,
      'MonthlyReimbursementReset': monthlyReimbursementReset,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.displayName == e2?.displayName &&
        e1?.fullName == e2?.fullName &&
        e1?.paye == e2?.paye &&
        e1?.selfEmployed == e2?.selfEmployed &&
        e1?.industry == e2?.industry &&
        e1?.job == e2?.job &&
        e1?.workplace == e2?.workplace &&
        e1?.defaultVehicle == e2?.defaultVehicle &&
        listEquality.equals(e1?.professionalBodies, e2?.professionalBodies) &&
        e1?.mandateWfh == e2?.mandateWfh &&
        e1?.hmrcAuth == e2?.hmrcAuth &&
        e1?.firstName == e2?.firstName &&
        e1?.surname == e2?.surname &&
        e1?.totalRefundEstimate == e2?.totalRefundEstimate &&
        e1?.totalDeductible == e2?.totalDeductible &&
        e1?.totalNonDeductible == e2?.totalNonDeductible &&
        e1?.totalCosts == e2?.totalCosts &&
        e1?.nation == e2?.nation &&
        e1?.taxBracket == e2?.taxBracket &&
        e1?.totalCarMiles == e2?.totalCarMiles &&
        e1?.expensesNumber == e2?.expensesNumber &&
        e1?.resetCarMiles == e2?.resetCarMiles &&
        e1?.privacyPolicyAndTermsOfService ==
            e2?.privacyPolicyAndTermsOfService &&
        e1?.privacyPolicyAndTermsOfServiceDate ==
            e2?.privacyPolicyAndTermsOfServiceDate &&
        e1?.monthlyReimbursementWorkplaceTravel ==
            e2?.monthlyReimbursementWorkplaceTravel &&
        e1?.monthlyReimbursementHomeTravel ==
            e2?.monthlyReimbursementHomeTravel &&
        e1?.monthlyReimbursementAmount == e2?.monthlyReimbursementAmount &&
        e1?.monthlyReimbursementRemaining ==
            e2?.monthlyReimbursementRemaining &&
        e1?.monthlyReimbursementReset == e2?.monthlyReimbursementReset;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.displayName,
        e?.fullName,
        e?.paye,
        e?.selfEmployed,
        e?.industry,
        e?.job,
        e?.workplace,
        e?.defaultVehicle,
        e?.professionalBodies,
        e?.mandateWfh,
        e?.hmrcAuth,
        e?.firstName,
        e?.surname,
        e?.totalRefundEstimate,
        e?.totalDeductible,
        e?.totalNonDeductible,
        e?.totalCosts,
        e?.nation,
        e?.taxBracket,
        e?.totalCarMiles,
        e?.expensesNumber,
        e?.resetCarMiles,
        e?.privacyPolicyAndTermsOfService,
        e?.privacyPolicyAndTermsOfServiceDate,
        e?.monthlyReimbursementWorkplaceTravel,
        e?.monthlyReimbursementHomeTravel,
        e?.monthlyReimbursementAmount,
        e?.monthlyReimbursementRemaining,
        e?.monthlyReimbursementReset
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
