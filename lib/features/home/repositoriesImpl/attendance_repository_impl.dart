import 'package:either_dart/either.dart';
import 'package:vlts_swc/core/errors/failure.dart';
import 'package:vlts_swc/core/network/api_client.dart';
import 'package:vlts_swc/core/network/api_endpoints.dart';
import 'package:vlts_swc/core/network/base_api_response.dart';
import 'package:vlts_swc/models/EmployeDetails.dart';

import '../../../models/Items.dart';
import '../../../models/MarkAttendanceModel.dart';
import '../repositories/attendance_repository.dart';

/// Concrete implementation of [AttendanceRepository] using [ApiClient].
class AttendanceRepositoryImpl implements AttendanceRepository {
  final ApiClient apiClient;

  AttendanceRepositoryImpl({ApiClient? apiClient})
      : apiClient = apiClient ?? ApiClient.instance;

  Future<Either<Failure, ApiResponse<List<Items>>>> _fetchItemsList(
    String endpoint,
    Map<String, dynamic> requestBody,
  ) {
    return apiClient.post<ApiResponse<List<Items>>>(
      endpoint,
      data: requestBody,
      fromJson: (json) => ApiResponse.fromJson(
        json as Map<String, dynamic>,
        (data) => (data is List)
            ? data.map((e) => Items.fromJson(e)).toList()
            : <Items>[],
        dataKey: 'data',
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<List<Items>>>> getWardList({
    required Map<String, dynamic> requestBody,
  }) =>
      _fetchItemsList(ApiEndpoints.getWardList, requestBody);

  @override
  Future<Either<Failure, ApiResponse<List<Items>>>> getParkingList({
    required Map<String, dynamic> requestBody,
  }) =>
      _fetchItemsList(ApiEndpoints.getParkingList, requestBody);

  @override
  Future<Either<Failure, MarkAttendanceModel>> getAttendanceEmployeeList({
    required Map<String, dynamic> requestBody,
  }) {
    return apiClient.post<MarkAttendanceModel>(
      ApiEndpoints.getAttendanceEmployeeList,
      data: requestBody,
      fromJson: (json) =>
          MarkAttendanceModel.fromJson(json as Map<String, dynamic>),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<dynamic>>> saveAttendance({
    required Map<String, dynamic> requestBody,
  }) {
    return apiClient.post<ApiResponse<dynamic>>(
      ApiEndpoints.saveAttendance,
      data: requestBody,
      fromJson: (json) => ApiResponse<dynamic>.fromJson(
        json as Map<String, dynamic>,
        (data) => data,
        dataKey: 'data',
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<List<EmployeDetails>>>>
      getAttendanceReport({required Map<String, dynamic> requestBody}) {
    return apiClient.post<ApiResponse<List<EmployeDetails>>>(
      ApiEndpoints.getAttendanceReport,
      data: requestBody,
      fromJson: (json) => ApiResponse.fromJson(
        json as Map<String, dynamic>,
        (data) => (data is List)
            ? data.map((e) => EmployeDetails.fromJson(e)).toList()
            : <EmployeDetails>[],
        dataKey: 'data',
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<List<EmployeDetails>>>>
      getAttendanceSummaryReport({required Map<String, dynamic> requestBody}) {
    return apiClient.post<ApiResponse<List<EmployeDetails>>>(
      ApiEndpoints.getAttendanceSummaryReport,
      data: requestBody,
      fromJson: (json) => ApiResponse.fromJson(
        json as Map<String, dynamic>,
        (data) => (data is List)
            ? data.map((e) => EmployeDetails.fromJson(e)).toList()
            : <EmployeDetails>[],
        dataKey: 'data',
      ),
    );
  }
}
