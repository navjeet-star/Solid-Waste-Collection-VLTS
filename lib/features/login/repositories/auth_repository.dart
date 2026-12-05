import 'package:either_dart/either.dart';
import 'package:vlts_swc/models/LoginModel.dart';
import '../../../../core/errors/failure.dart';

/// Repository contract for authentication in MVVM architecture.
abstract class AuthRepository {
  Future<Either<Failure, LoginModel>> login({
    required String loginId,
    required String password,
    required String? salt,
  });

  Future<Either<Failure, LoginModel>> getOTP({
    required String mobileNo,
    required String smsSignature,
  });

  Future<Either<Failure, LoginModel>> userAuthentication({
    required String mobileNo,
    required String otp,
  });

  Future<Either<Failure, LoginModel>> userRegistration({
    required String mobileNo,
    required String otp,
    required String name,
  });
}



