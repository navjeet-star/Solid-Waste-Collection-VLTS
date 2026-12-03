
import 'package:dio/adapter.dart';
import 'package:dio/dio.dart';
import 'package:either_dart/either.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart' hide Response;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:vlts_swc/core/aes_encypt.dart';
import 'package:vlts_swc/models/Tokens.dart';
import '../../app/routes/app_pages.dart';
import '../../common_utils/common_functions.dart';
import '../errors/failure.dart';
import '../storage/secure_storage_service.dart';
import '../storage/shared_prefs_service.dart';
import 'api_endpoints.dart';
import 'base_api_response.dart';
import 'error_handler.dart';
import 'network_info.dart';

class ApiClient {
  ApiClient._() {
    _dio = _createDio();
  }

  static ApiClient? _instance;

  static ApiClient get instance =>
      _instance ??= ApiClient._();

  late final Dio _dio;

  Dio get dio => _dio;

  Future<String?>? _refreshFuture;
  bool _isLoggingOut = false;

  // ==========================================
  // DIO INITIALIZATION
  // ==========================================

  Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        connectTimeout: ApiEndpoints.connectTimeout,
        receiveTimeout: ApiEndpoints.receiveTimeout,
        sendTimeout: ApiEndpoints.sendTimeout,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    // Allow self-signed certificates in debug only.
    if (!kReleaseMode) {
      (dio.httpClientAdapter as DefaultHttpClientAdapter)
          .onHttpClientCreate = (client) {
        client.badCertificateCallback =
            (cert, host, port) => true;
        return client;
      };
    }

    // ==========================================
    // AUTHORIZATION INTERCEPTOR
    // ==========================================

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          try {
            if (options.extra['skipAuth'] != true) {
              final token = await SharedPrefsService.getAccessToken();

              if (token != null &&
                  token.isNotEmpty &&
                  !options.headers.containsKey('Authorization')) {
                options.headers['Authorization'] = 'Bearer $token';
              }
            }

            handler.next(options);
          } catch (e) {
            handler.reject(
              DioError (
                requestOptions: options,
                error: e,
              ),
            );
          }
        },
        onResponse: (response, handler) async {
          final opts = response.requestOptions;
          if (opts.extra['_retried'] != true &&
              !opts.uri.toString().contains('DepartmentUserAuthentication') &&
              _isTokenExpired(response.data)) {
            try {
              final retried = await _retryWithFreshToken(opts);
              if (retried != null) return handler.resolve(retried);
            } on DioError catch (retryErr) {
              return handler.reject(retryErr);
            }
          }
          return handler.next(response);
        },
        onError: (DioError err, handler) async {
          final opts = err.requestOptions;
          if (err.response?.statusCode == 401 &&
              opts.extra['_retried'] != true &&
              !opts.uri.toString().contains('DepartmentUserAuthentication')) {
            try {
              final retried = await _retryWithFreshToken(opts);
              if (retried != null) return handler.resolve(retried);
            } on DioError catch (retryErr) {
              return handler.next(retryErr);
            }
          }
          return handler.next(err);
        },
      ),
    );

    // ==========================================
    // API LOGGER
    // ==========================================

    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          request: true,
          requestHeader: false,
          requestBody: true,
          responseHeader: false,
          responseBody: true,
          error: true,
          compact: true,
          maxWidth: 90,
        ),
      );
    }

    return dio;
  }

  // ==========================================
  // TOKEN REFRESH & RETRY
  // ==========================================

  bool _isTokenExpired(dynamic data) {
    if (data is! Map) return false;
    final rawStatus = data['Status'] ?? data['status'];
    final status = rawStatus is int
        ? rawStatus
        : int.tryParse(rawStatus?.toString() ?? '');
    return status == 401;
  }

  Future<Response<dynamic>?> _retryWithFreshToken(RequestOptions opts) async {
    final failedAuth = opts.headers['Authorization']?.toString() ?? '';
    final failedToken = failedAuth.startsWith('Bearer ')
        ? failedAuth.substring(7).trim()
        : failedAuth.trim();

    final latestToken = await SharedPrefsService.getAccessToken();
    final String? tokenToUse;
    if (latestToken != null &&
        latestToken.isNotEmpty &&
        failedToken.isNotEmpty &&
        latestToken != failedToken) {
      // Another request already refreshed the token; reuse it without regenerating.
      _isLoggingOut = false;
      tokenToUse = latestToken;
    } else {
      tokenToUse = await _refreshAccessToken();
    }

    if (tokenToUse != null && tokenToUse.isNotEmpty) {
      opts.headers['Authorization'] = 'Bearer $tokenToUse';
      opts.extra['_retried'] = true;
      return _dio.fetch(opts);
    }
    return null;
  }

  Future<String?> _refreshAccessToken() {
    _refreshFuture ??=
        _performTokenRefresh().whenComplete(() => _refreshFuture = null);
    return _refreshFuture!;
  }

  Future<String?> _performTokenRefresh() async {
    try {
      final currentRefreshToken = await SharedPrefsService.getRefreshToken() ?? '';
      final profile = await SharedPrefsService.getProfile();
      final encryptionHelper = AESENCRYPTION();

      final encryptedMobileNo = encryptionHelper.aesEncryption(plainText:  profile?.mobileNo??'',);
      final encryptedLoginId= encryptionHelper.aesEncryption(plainText:  profile?.loginID??'',);

      final encryptedRefreshToken = encryptionHelper.aesEncryption(plainText: currentRefreshToken,);
      final encryptedFlag = encryptionHelper.aesEncryption(plainText: "A");
      // Static payload for now; replace with encrypted profile/storage values later.
      final requestBody = {
        'MobileNo': encryptedMobileNo,
        'LoginID': encryptedLoginId,
        'RefreshToken':encryptedRefreshToken,
        'Flag': encryptedFlag,
      };

      final response = await _dio.post(
        ApiEndpoints.regenerateAccessToken,
        data: requestBody,
        options: Options(extra: const {'_retried': true, 'skipAuth': true}),
      );

      final data = response.data;
      if (data is Map<String, dynamic>) {
        final rawStatus = data['Status'] ?? data['status'];
        final status = rawStatus is int
            ? rawStatus
            : int.tryParse(rawStatus?.toString() ?? '');
        final isSuccess = status != null && status >= 200 && status <= 299;

        if (isSuccess) {
          final tokens =
              Tokens.fromJson(data['Tokens'] ?? data['data'] ?? data);
          final newAccess = tokens.accessToken ?? '';
          if (newAccess.isNotEmpty) {
            _isLoggingOut = false;
            await SecureStorageService.saveTokens(
              accessToken: newAccess,
              refreshToken: (tokens.refreshToken?.isNotEmpty ?? false)
                  ? tokens.refreshToken!
                  : currentRefreshToken,
            );
            return newAccess;
          }
        }
      }
    } catch (_) {}

    await _handleSessionExpired();
    return null;
  }

  Future<void> _handleSessionExpired() async {
    if (_isLoggingOut) return;
    _isLoggingOut = true;

    try {
      await SharedPrefsService.logout();
    } catch (_) {}

    if (Get.currentRoute != Routes.login && Get.key.currentState != null) {
      Get.offAllNamed(Routes.login);
    }
  }

  // ==========================================
  // CORE REQUEST METHOD
  // ==========================================

  Future<Either<Failure, T>> _request<T>({
    required String method,
    required String url,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    required T Function(dynamic json) fromJson,
    bool checkInternet = true,
    bool showErrorToast = true,
  }) async {
    // Check internet connection
    if (checkInternet &&
        !await NetworkInfo.isConnected()) {
      const message =
          'No internet connection. Please check your network.';

      if (showErrorToast) {
        CommonFunctions.showToast(message);
      }

      return Left(
        const NetworkFailure(message: message),
      );
    }

    try {
      final response = await _dio.request(
        url,
        data: data,
        queryParameters: queryParameters,
        options: (options ?? Options()).copyWith(
          method: method,
        ),
      );

      if (response.data == null) {
        return Left(
          const ServerFailure(
            message: 'Empty response from server.',
          ),
        );
      }

      final model = fromJson(response.data);

      // Validate API response
      if (model is BaseApiResponse && !model.isSuccess) {
        final message =
        (model.message != null &&
            model.message!.trim().isNotEmpty)
            ? model.message!
            : 'Request failed. Please try again.';

        if (showErrorToast) {
          CommonFunctions.showToast(message);
        }

        return Left(
          ServerFailure(message: message),
        );
      }

      return Right(model);
    } on DioError  catch (e) {
      final exception =
      ApiErrorHandler.handleDioError(e);

      if (showErrorToast) {
        CommonFunctions.showToast(exception.message);
      }

      return Left(
        ServerFailure(
          message: exception.message,
          statusCode: exception.statusCode,
        ),
      );
    } catch (e) {
      final message = e.toString();

      if (showErrorToast) {
        CommonFunctions.showToast(message);
      }

      return Left(
        ServerFailure(message: message),
      );
    }
  }

  // ==========================================
  // POST REQUEST
  // ==========================================

  Future<Either<Failure, T>> post<T>(
      String url, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        required T Function(dynamic json) fromJson,
        bool checkInternet = true,
        bool showErrorToast = true,
      }) {
    return _request<T>(
      method: 'POST',
      url: url,
      data: data,
      queryParameters: queryParameters,
      options: options,
      fromJson: fromJson,
      checkInternet: checkInternet,
      showErrorToast: showErrorToast,
    );
  }

  // ==========================================
  // GET REQUEST
  // ==========================================

  Future<Either<Failure, T>> get<T>(
      String url, {
        Map<String, dynamic>? queryParameters,
        Options? options,
        required T Function(dynamic json) fromJson,
        bool checkInternet = true,
        bool showErrorToast = true,
      }) {
    return _request<T>(
      method: 'GET',
      url: url,
      queryParameters: queryParameters,
      options: options,
      fromJson: fromJson,
      checkInternet: checkInternet,
      showErrorToast: showErrorToast,
    );
  }
}
