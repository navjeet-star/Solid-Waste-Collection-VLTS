import 'package:either_dart/either.dart';
import 'package:vlts_swc/models/LoginModel.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import 'auth_repository.dart';

/// Concrete implementation of [LoginRepository].
/// Executes authentication API calls directly via [ApiClient].
class AuthRepositoryImpl implements AuthRepository {
  final ApiClient apiClient;

  AuthRepositoryImpl({ApiClient? apiClient})
      : apiClient = apiClient ?? ApiClient.instance;

  @override
  Future<Either<Failure, LoginModel>> login({
    required String loginId,
    required String password,
    required String? salt,
  }) {
    return apiClient.post<LoginModel>(
      ApiEndpoints.departmentUserAuth,
      data: {
        "LoginID": loginId,
        "Password": password,
        "Salt": salt,
      },
      fromJson: (json) => LoginModel.fromJson(json as Map<String, dynamic>),
    );
  }


  @override
  Future<Either<Failure, LoginModel>> getOTP({
    required String mobileNo,
    required String smsSignature,

  }) {
    return apiClient.post<LoginModel>(
      ApiEndpoints.getOTP,
      data: {
        "MobileNo": mobileNo,
        "SMSSignature": smsSignature,
      },
      fromJson: (json) => LoginModel.fromJson(json as Map<String, dynamic>),
    );
  }

  @override
  Future<Either<Failure, LoginModel>> userAuthentication({
    required String mobileNo,
    required String otp,

  }) {
    return apiClient.post<LoginModel>(
      ApiEndpoints.userAuthentication,
      data: {
        "MobileNo": mobileNo,
        "OTP": otp,
      },
      fromJson: (json) => LoginModel.fromJson(json as Map<String, dynamic>),
    );
  }

  @override
  Future<Either<Failure, LoginModel>> userRegistration({
    required String mobileNo,
    required String otp,
    required String name,
  }) {
    return apiClient.post<LoginModel>(
      ApiEndpoints.mobileUserRegistration,
      data: {
        "MobileNo": mobileNo,
        "OTP": otp,
        "Name": name,
      },
      fromJson: (json) => LoginModel.fromJson(json as Map<String, dynamic>),
    );
  }
}
