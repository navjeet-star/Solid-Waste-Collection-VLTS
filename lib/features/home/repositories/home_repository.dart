import 'package:either_dart/either.dart';
import 'package:vlts_swc/core/network/base_api_response.dart';
import 'package:vlts_swc/models/AttendanceStatusModel.dart';
import 'package:vlts_swc/models/DashboardModel.dart';
import 'package:vlts_swc/models/UlbMasterModel.dart';
import '../../../../core/errors/failure.dart';

/// Repository contract for Home screen and ULB progress data.
abstract class HomeRepository {
  Future<Either<Failure, ApiResponse<List<DashboardModel>>>> getDashboardData({
    required Map<String, dynamic> requestBody,
  });

  Future<Either<Failure, ApiResponse<List<AttendanceStatusList>>>>
      getAttendanceStatus({
    required Map<String, dynamic> requestBody,
  });

  Future<Either<Failure, ApiResponse<List<UlbMasterModel>>>> getUlbNameList({ required Map<String, dynamic> requestBody,});
}
