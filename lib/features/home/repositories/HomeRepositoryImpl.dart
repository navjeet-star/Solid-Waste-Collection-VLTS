import 'package:either_dart/either.dart';
import 'package:vlts_swc/core/network/base_api_response.dart';
import 'package:vlts_swc/models/DashboardModel.dart';
import 'package:vlts_swc/models/UlbDetailsModel.dart';
import 'package:vlts_swc/models/UlbMasterModel.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import 'home_repository.dart';

/// Concrete implementation of [HomeRepository].
/// Executes ULB progress API requests directly via [ApiClient].
class HomeRepositoryImpl implements HomeRepository {
  final ApiClient apiClient;

  HomeRepositoryImpl({ApiClient? apiClient})
      : apiClient = apiClient ?? ApiClient.instance;

  @override
  Future<Either<Failure, ApiResponse<List<DashboardModel>>>> getDashboardData({
    required Map<String, dynamic> requestBody,
  }) {
    return apiClient.post<ApiResponse<List<DashboardModel>>>(
      ApiEndpoints.getDashboardData,
      data: requestBody,
      fromJson: (json) => ApiResponse.fromJson(
        json as Map<String, dynamic>,
        (data) => (data is List)
            ? data.map((e) => DashboardModel.fromJson(e)).toList()
            : (data is Map
                ? [DashboardModel.fromJson(data)]
                : <DashboardModel>[]),
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>>
      getAttendanceStatus({
    required Map<String, dynamic> requestBody,
  }) {
    return apiClient.post<ApiResponse<List<UlbDetailsModel>>>(
      ApiEndpoints.getAttendanceStatus,
      data: requestBody,
      fromJson: (json) => ApiResponse.fromJson(
        json as Map<String, dynamic>,
        (data) => (data is List)
            ? data.map((e) => UlbDetailsModel.fromJson(e)).toList()
            : <UlbDetailsModel>[],
        dataKey: 'attendance_status_list',
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<List<UlbMasterModel>>>> getUlbNameList({required Map<String, dynamic> requestBody}) {
    return apiClient.post<ApiResponse<List<UlbMasterModel>>>(
      ApiEndpoints.uLBNameList,
      data: requestBody,
      fromJson: (json) => ApiResponse.fromJson(
        json as Map<String, dynamic>,
        (data) => (data is List)
            ? data.map((e) => UlbMasterModel.fromJson(e)).toList()
            : <UlbMasterModel>[],
        dataKey: 'ULBNameList',
      ),
    );
  }
}
