import 'package:either_dart/either.dart';
import 'package:vlts_swc/core/errors/failure.dart';
import 'package:vlts_swc/core/network/base_api_response.dart';
import 'package:vlts_swc/models/EmployeDetails.dart';
import 'package:vlts_swc/models/Items.dart';

import '../../../models/MarkAttendanceModel.dart';

/// Repository contract for attendance wards, parkings, and employee list.
abstract class AttendanceRepository {
  Future<Either<Failure, ApiResponse<List<Items>>>> getWardList({
    required Map<String, dynamic> requestBody,
  });

  Future<Either<Failure, ApiResponse<List<Items>>>> getParkingList({
    required Map<String, dynamic> requestBody,
  });

  Future<Either<Failure, MarkAttendanceModel>> getAttendanceEmployeeList({
    required Map<String, dynamic> requestBody,
  });

  Future<Either<Failure, ApiResponse<dynamic>>> saveAttendance({
    required Map<String, dynamic> requestBody,
  });

  Future<Either<Failure, ApiResponse<List<EmployeDetails>>>>
      getAttendanceSummaryReport({
    required Map<String, dynamic> requestBody,
  });

  Future<Either<Failure, ApiResponse<List<EmployeDetails>>>>
      getAttendanceReport({
    required Map<String, dynamic> requestBody,
  });
}
