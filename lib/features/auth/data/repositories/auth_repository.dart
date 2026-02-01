import '../../../core/network/network_service.dart';
import '../domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<ApiResponse<AuthTokens>> login(String phone, String password);
  Future<ApiResponse<AuthTokens>> register(RegisterRequest request);
  Future<ApiResponse<void>> logout();
  Future<ApiResponse<void>> sendVerificationCode(String phone);
  Future<ApiResponse<void>> verifyPhone(String phone, String code);
  Future<ApiResponse<void>> forgotPassword(String phone);
  Future<ApiResponse<void>> resetPassword(String phone, String newPassword);
  Future<ApiResponse<void>> changePassword(
    String currentPassword,
    String newPassword,
  );
  Future<ApiResponse<User>> getCurrentUser();
  Future<ApiResponse<User>> updateProfile(UserProfile profile);
  Future<ApiResponse<void>> updateWorkerProfile(WorkerProfile profile);
  Future<ApiResponse<void>> submitVerification(VerificationRequest request);
  Future<ApiResponse<bool>> checkPhoneExists(String phone);
  Future<ApiResponse<bool>> isLoggedIn();
}

class RegisterRequest {
  final String phone;
  final String password;
  final String confirmPassword;
  final String name;
  final UserType userType;

  RegisterRequest({
    required this.phone,
    required this.password,
    required this.confirmPassword,
    required this.name,
    required this.userType,
  });

  Map<String, dynamic> toJson() => {
        'phone': phone,
        'password': password,
        'confirmPassword': confirmPassword,
        'name': name,
        'userType': userType.name,
      };
}

class VerificationRequest {
  final String idCardFrontUrl;
  final String idCardBackUrl;
  final String idCardNumber;
  final String? recommendationLetterUrl;
  final List<String>? certifications;

  VerificationRequest({
    required this.idCardFrontUrl,
    required this.idCardBackUrl,
    required this.idCardNumber,
    this.recommendationLetterUrl,
    this.certifications,
  });

  Map<String, dynamic> toJson() => {
        'idCardFrontUrl': idCardFrontUrl,
        'idCardBackUrl': idCardBackUrl,
        'idCardNumber': idCardNumber,
        'recommendationLetterUrl': recommendationLetterUrl,
        'certifications': certifications,
      };
}

class AuthRepositoryImpl implements AuthRepository {
  final NetworkService networkService;

  AuthRepositoryImpl(this.networkService);

  @override
  Future<ApiResponse<AuthTokens>> login(String phone, String password) async {
    return await networkService.post(
      '/auth/login',
      data: {'phone': phone, 'password': password},
      fromJsonT: (json) => AuthTokens.fromJson(json),
    );
  }

  @override
  Future<ApiResponse<AuthTokens>> register(RegisterRequest request) async {
    return await networkService.post(
      '/auth/register',
      data: request.toJson(),
      fromJsonT: (json) => AuthTokens.fromJson(json),
    );
  }

  @override
  Future<ApiResponse<void>> logout() async {
    return await networkService.post('/auth/logout');
  }

  @override
  Future<ApiResponse<void>> sendVerificationCode(String phone) async {
    return await networkService.post(
      '/auth/send-verification-code',
      data: {'phone': phone},
    );
  }

  @override
  Future<ApiResponse<void>> verifyPhone(String phone, String code) async {
    return await networkService.post(
      '/auth/verify-phone',
      data: {'phone': phone, 'code': code},
    );
  }

  @override
  Future<ApiResponse<void>> forgotPassword(String phone) async {
    return await networkService.post(
      '/auth/forgot-password',
      data: {'phone': phone},
    );
  }

  @override
  Future<ApiResponse<void>> resetPassword(
    String phone,
    String newPassword,
  ) async {
    return await networkService.post(
      '/auth/reset-password',
      data: {'phone': phone, 'newPassword': newPassword},
    );
  }

  @override
  Future<ApiResponse<void>> changePassword(
    String currentPassword,
    String newPassword,
  ) async {
    return await networkService.post(
      '/auth/change-password',
      data: {
        'currentPassword': currentPassword,
        'newPassword': newPassword,
      },
    );
  }

  @override
  Future<ApiResponse<User>> getCurrentUser() async {
    return await networkService.get(
      '/auth/me',
      fromJsonT: (json) => User.fromJson(json),
    );
  }

  @override
  Future<ApiResponse<User>> updateProfile(UserProfile profile) async {
    return await networkService.patch(
      '/auth/profile',
      data: profile.toJson(),
      fromJsonT: (json) => User.fromJson(json),
    );
  }

  @override
  Future<ApiResponse<void>> updateWorkerProfile(WorkerProfile profile) async {
    return await networkService.patch(
      '/auth/worker-profile',
      data: profile.toJson(),
    );
  }

  @override
  Future<ApiResponse<void>> submitVerification(
    VerificationRequest request,
  ) async {
    return await networkService.post(
      '/auth/submit-verification',
      data: request.toJson(),
    );
  }

  @override
  Future<ApiResponse<bool>> checkPhoneExists(String phone) async {
    return await networkService.get(
      '/auth/check-phone/$phone',
      fromJsonT: (json) => json['exists'] as bool,
    );
  }

  @override
  Future<ApiResponse<bool>> isLoggedIn() async {
    return await networkService.get(
      '/auth/check-token',
      fromJsonT: (json) => json['valid'] as bool,
    );
  }
}
