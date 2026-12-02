import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../common_utils/common_constants.dart';

/// Base response class for API models containing common fields:
/// `Status`, `Code`, and `Message`.
abstract class BaseApiResponse extends Equatable {
  @JsonKey(name: 'Status')
  final int? status;

  @JsonKey(name: 'Code')
  final String? code;

  @JsonKey(name: 'Message')
  final String? message;

  const BaseApiResponse({
    this.status,
    this.code,
    this.message,
  });

  /// Success is determined strictly by HTTP-style [status] in 200..299.
  bool get isSuccess => status != null && status! >= 200 && status! <= 299;

  /// Client error when [status] is in 400..499.
  bool get isClientError => status != null && status! >= 400 && status! <= 499;

  /// Server error when [status] is in 500..599.
  bool get isServerError => status != null && status! >= 500 && status! <= 599;

  @override
  List<Object?> get props => [status, code, message];
}

/// Standardized generic API response envelope across all modules:
/// Contains [status], [code], [message], [data], and [isSuccess].
class ApiResponse<T> extends BaseApiResponse {
  @JsonKey(name: 'data')
  final T? data;

  const ApiResponse({
    super.status,
    super.code,
    super.message,
    this.data,
  });

  factory ApiResponse.success(
    T? data, {
    int? status,
    String? message,
    String? code,
  }) {
    return ApiResponse<T>(
      status: status ?? 200,
      code: code ?? CommonConstants.successCode,
      message: message ?? 'Success',
      data: data,
    );
  }

  factory ApiResponse.error(
    String message, {
    int? status,
    String? code,
  }) {
    return ApiResponse<T>(
      status: status ?? 400,
      code: code ?? 'E',
      message: message,
      data: null,
    );
  }

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic json) fromJsonT, {
    String? dataKey,
  }) {
    dynamic rawData;
    if (dataKey != null && json.containsKey(dataKey)) {
      rawData = json[dataKey];
    } else if (json.containsKey('data')) {
      rawData = json['data'];
    } else if (json.containsKey('Data')) {
      rawData = json['Data'];
    } else {
      for (final key in json.keys) {
        final lower = key.toLowerCase();
        if (lower != 'status' && lower != 'code' && lower != 'message') {
          rawData = json[key];
          break;
        }
      }
    }

    final rawStatus = json['Status'] ?? json['status'];
    final int? parsedStatus = rawStatus is int
        ? rawStatus
        : int.tryParse(rawStatus?.toString() ?? '');

    String? parsedCode = (json['Code'] ?? json['code'])?.toString();
    String? parsedMessage = json['Message']?.toString() ??
        (json['message'] is String ? json['message'] as String : null);

    if (json['message'] is Map) {
      final msgMap = json['message'] as Map;
      parsedCode ??= msgMap['Code']?.toString() ?? msgMap['status']?.toString();
      parsedMessage ??=
          msgMap['Message']?.toString() ?? msgMap['messageInfo']?.toString();
    }

    return ApiResponse<T>(
      status: parsedStatus,
      code: parsedCode,
      message: parsedMessage,
      data: rawData != null ? fromJsonT(rawData) : null,
    );
  }

  @override
  List<Object?> get props => [status, code, message, data];
}
