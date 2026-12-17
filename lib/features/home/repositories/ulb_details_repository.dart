import 'package:either_dart/either.dart';
import 'package:vlts_swc/core/errors/failure.dart';
import 'package:vlts_swc/core/network/base_api_response.dart';
import 'package:vlts_swc/models/UlbDetailsModel.dart';
import 'package:vlts_swc/models/UlbMasterModel.dart';

/// Repository contract for fetching ULB-wise details and ULB master list.
abstract class UlbDetailsRepository {
  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>> getUlbWiseDetails({
    required Map<String, dynamic> requestBody,
  });

  Future<Either<Failure, ApiResponse<List<UlbMasterModel>>>> getUlbNameList({
    required Map<String, dynamic> requestBody,
  });

  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>>
      getAttendanceStatus({
    required Map<String, dynamic> requestBody,
  });

  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>>
      getUlbWiseProgressSummary({
    required Map<String, dynamic> requestBody,
  });

  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>>
      getAllUlbProgressList({
    required Map<String, dynamic> requestBody,
  });
}
