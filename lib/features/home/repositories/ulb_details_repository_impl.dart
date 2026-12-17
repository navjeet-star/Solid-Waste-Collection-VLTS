import 'package:either_dart/either.dart';
import 'package:vlts_swc/core/errors/failure.dart';
import 'package:vlts_swc/core/network/api_client.dart';
import 'package:vlts_swc/core/network/api_endpoints.dart';
import 'package:vlts_swc/core/network/base_api_response.dart';
import 'package:vlts_swc/features/home/repositories/ulb_details_repository.dart';
import 'package:vlts_swc/models/UlbDetailsModel.dart';
import 'package:vlts_swc/models/UlbMasterModel.dart';

/// Concrete implementation of [UlbDetailsRepository] using [ApiClient].
class UlbDetailsRepositoryImpl implements UlbDetailsRepository {
  final ApiClient apiClient;

  UlbDetailsRepositoryImpl({ApiClient? apiClient})
      : apiClient = apiClient ?? ApiClient.instance;

  @override
  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>> getUlbWiseDetails({
    required Map<String, dynamic> requestBody,
  }) {
    return apiClient.post<ApiResponse<List<UlbDetailsModel>>>(
      ApiEndpoints.getUlbWiseDetails,
      data: requestBody,
      fromJson: (json) => ApiResponse.fromJson(
        json as Map<String, dynamic>,
        (data) => (data is List)
            ? data.map((e) => UlbDetailsModel.fromJson(e)).toList()
            : <UlbDetailsModel>[],
        dataKey: 'data',
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<List<UlbMasterModel>>>> getUlbNameList({
    required Map<String, dynamic> requestBody,
  }) {
    return apiClient.post<ApiResponse<List<UlbMasterModel>>>(
      ApiEndpoints.uLBNameList,
      data: requestBody,
      fromJson: (json) => ApiResponse.fromJson(
        json as Map<String, dynamic>,
        (data) => (data is List)
            ? data.map((e) => UlbMasterModel.fromJson(e)).toList()
            : <UlbMasterModel>[],
        dataKey: 'ulb_name_list',
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>> getAttendanceStatus({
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
        dataKey: 'data',
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>>
      getUlbWiseProgressSummary({
    required Map<String, dynamic> requestBody,
  }) {
    return apiClient.post<ApiResponse<List<UlbDetailsModel>>>(
      ApiEndpoints.getUlbWiseProgressSummary,
      data: requestBody,
      fromJson: (json) => ApiResponse.fromJson(
        json as Map<String, dynamic>,
        (data) => (data is List)
            ? data.map((e) => UlbDetailsModel.fromJson(e)).toList()
            : (data is Map
                ? [UlbDetailsModel.fromJson(data)]
                : <UlbDetailsModel>[]),
        dataKey: 'data',
      ),
    );
  }

  @override
  Future<Either<Failure, ApiResponse<List<UlbDetailsModel>>>>
      getAllUlbProgressList({
    required Map<String, dynamic> requestBody,
  }) {
    return apiClient.post<ApiResponse<List<UlbDetailsModel>>>(
      ApiEndpoints.getAllUlbProgressList,
      data: requestBody,
      fromJson: (json) => ApiResponse.fromJson(
        json as Map<String, dynamic>,
        (data) => (data is List)
            ? data.map((e) => UlbDetailsModel.fromJson(e)).toList()
            : <UlbDetailsModel>[],
        dataKey: 'data',
      ),
    );
  }
}
