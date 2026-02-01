import 'package:json_annotation/json_annotation.dart';

part 'user_entity.g.dart';

enum UserType { client, worker, admin }

enum VerificationStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('verified')
  verified,
  @JsonValue('rejected')
  rejected,
  @JsonValue('expired')
  expired,
}

@JsonSerializable()
class User {
  final String id;
  final String phone;
  final String? email;
  final UserType userType;
  final UserProfile profile;
  final VerificationStatus verificationStatus;
  final UserVerification? verification;
  final UserSettings settings;
  final WalletInfo wallet;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? lastLoginAt;

  User({
    required this.id,
    required this.phone,
    this.email,
    required this.userType,
    required this.profile,
    required this.verificationStatus,
    this.verification,
    required this.settings,
    required this.wallet,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    this.lastLoginAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);

  bool get isVerified => verificationStatus == VerificationStatus.verified;
  bool get isWorker => userType == UserType.worker;
  bool get isClient => userType == UserType.client;
}

@JsonSerializable()
class UserProfile {
  final String name;
  final String? nickname;
  final String? avatar;
  final String? gender;
  final String? birthDate;
  final String? bio;

  UserProfile({
    required this.name,
    this.nickname,
    this.avatar,
    this.gender,
    this.birthDate,
    this.bio,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);
  Map<String, dynamic> toJson() => _$UserProfileToJson(this);
}

@JsonSerializable()
class UserVerification {
  final DateTime? identityVerifiedAt;
  final DateTime? backgroundCheckedAt;
  final DateTime? validUntil;
  final String? idCardNumber;
  final String? idCardFrontUrl;
  final String? idCardBackUrl;
  final bool hasRecommendationLetter;
  final String? recommendationLetterUrl;
  final List<String>? certifications;

  UserVerification({
    this.identityVerifiedAt,
    this.backgroundCheckedAt,
    this.validUntil,
    this.idCardNumber,
    this.idCardFrontUrl,
    this.idCardBackUrl,
    this.hasRecommendationLetter = false,
    this.recommendationLetterUrl,
    this.certifications,
  });

  factory UserVerification.fromJson(Map<String, dynamic> json) =>
      _$UserVerificationFromJson(json);
  Map<String, dynamic> toJson() => _$UserVerificationToJson(this);
}

@JsonSerializable()
class UserSettings {
  final bool notificationsEnabled;
  final bool locationEnabled;
  final String language;
  final bool darkMode;

  UserSettings({
    this.notificationsEnabled = true,
    this.locationEnabled = true,
    this.language = 'zh-TW',
    this.darkMode = false,
  });

  factory UserSettings.fromJson(Map<String, dynamic> json) =>
      _$UserSettingsFromJson(json);
  Map<String, dynamic> toJson() => _$UserSettingsToJson(this);
}

@JsonSerializable()
class WalletInfo {
  final double balance;
  final double pendingAmount;
  final double totalEarned;

  WalletInfo({
    this.balance = 0,
    this.pendingAmount = 0,
    this.totalEarned = 0,
  });

  factory WalletInfo.fromJson(Map<String, dynamic> json) =>
      _$WalletInfoFromJson(json);
  Map<String, dynamic> toJson() => _$WalletInfoToJson(this);
}

@JsonSerializable()
class WorkerProfile extends UserProfile {
  final List<String> skills;
  final List<String> certifications;
  final List<String> serviceAreas;
  final double hourlyRate;
  final double rating;
  final int totalOrders;
  final double acceptanceRate;
  final String? bankAccount;
  final EmergencyContact? emergencyContact;

  WorkerProfile({
    required super.name,
    super.nickname,
    super.avatar,
    super.gender,
    super.birthDate,
    super.bio,
    this.skills = const [],
    this.certifications = const [],
    this.serviceAreas = const [],
    this.hourlyRate = 0,
    this.rating = 0,
    this.totalOrders = 0,
    this.acceptanceRate = 0,
    this.bankAccount,
    this.emergencyContact,
  });

  factory WorkerProfile.fromJson(Map<String, dynamic> json) =>
      _$WorkerProfileFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$WorkerProfileToJson(this);
}

@JsonSerializable()
class EmergencyContact {
  final String name;
  final String phone;
  final String relationship;

  EmergencyContact({
    required this.name,
    required this.phone,
    required this.relationship,
  });

  factory EmergencyContact.fromJson(Map<String, dynamic> json) =>
      _$EmergencyContactFromJson(json);
  Map<String, dynamic> toJson() => _$EmergencyContactFromJson(this);
}

@JsonSerializable()
class AuthTokens {
  final String accessToken;
  final String refreshToken;
  final DateTime expiresAt;

  AuthTokens({
    required this.accessToken,
    required this.refreshToken,
    required this.expiresAt,
  });

  factory AuthTokens.fromJson(Map<String, dynamic> json) =>
      _$AuthTokensFromJson(json);
  Map<String, dynamic> toJson() => _$AuthTokensToJson(this);

  bool get isExpired => DateTime.now().isAfter(expiresAt);
}
