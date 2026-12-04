import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart' hide Response;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vlts_swc/app/routes/app_pages.dart';
import 'package:vlts_swc/core/aes_encypt.dart';
import 'package:vlts_swc/core/network/api_client.dart';
import 'package:vlts_swc/core/network/api_endpoints.dart';
import 'package:vlts_swc/core/network/base_api_response.dart';
import 'package:vlts_swc/core/storage/secure_storage_service.dart';
import 'package:vlts_swc/core/storage/shared_prefs_service.dart';
import 'package:vlts_swc/models/LoginModel.dart';
import 'package:vlts_swc/models/ProfileDetail.dart';
import 'package:vlts_swc/models/Tokens.dart';

typedef _AdapterHandler = Future<ResponseBody> Function(
  RequestOptions options,
  int callIndex,
);

class _MockHttpClientAdapter implements HttpClientAdapter {
  final _AdapterHandler handler;
  int callCount = 0;

  _MockHttpClientAdapter(this.handler);

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    callCount++;
    return handler(options, callCount);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _jsonResponse(Map<String, dynamic> body, int statusCode) {
  return ResponseBody.fromString(
    jsonEncode(body),
    statusCode,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('BaseApiResponse & ApiResponse Status Rules', () {
    test('determines success strictly from Status 200-299 regardless of Code', () {
      final ok200 = ApiResponse<String>.fromJson(
        {'Status': 200, 'Message': 'Success message', 'Code': 'S', 'data': 'ok'},
        (d) => d.toString(),
      );
      expect(ok200.status, 200);
      expect(ok200.message, 'Success message');
      expect(ok200.data, 'ok');
      expect(ok200.isSuccess, isTrue);
      expect(ok200.isClientError, isFalse);
      expect(ok200.isServerError, isFalse);

      final ok201WithCodeE = ApiResponse<dynamic>.fromJson(
        {'Status': 201, 'Message': 'Created', 'Code': 'E', 'data': null},
        (d) => d,
      );
      expect(ok201WithCodeE.isSuccess, isTrue);

      final client400WithCodeS = ApiResponse<dynamic>.fromJson(
        {'Status': 400, 'Message': 'Bad request', 'Code': 'S', 'data': null},
        (d) => d,
      );
      expect(client400WithCodeS.isSuccess, isFalse);
      expect(client400WithCodeS.isClientError, isTrue);
      expect(client400WithCodeS.isServerError, isFalse);

      final server500 = ApiResponse<dynamic>.fromJson(
        {'Status': 500, 'Message': 'Server error', 'Code': 'E', 'data': null},
        (d) => d,
      );
      expect(server500.isSuccess, isFalse);
      expect(server500.isClientError, isFalse);
      expect(server500.isServerError, isTrue);
    });
  });

  group('ApiClient 401 RegenerateAccessTokenDepartmentUser Tests', () {
    const secureStorageChannel =
        MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
    final Map<String, String> secureStore = {};
    late HttpClientAdapter originalAdapter;

    setUp(() async {
      Get.reset();
      secureStore.clear();

      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(secureStorageChannel, (call) async {
        final args = (call.arguments as Map?)?.cast<String, dynamic>() ?? {};
        final key = args['key']?.toString();
        switch (call.method) {
          case 'write':
            if (key != null) secureStore[key] = args['value']?.toString() ?? '';
            return null;
          case 'read':
            return key != null ? secureStore[key] : null;
          case 'delete':
            if (key != null) secureStore.remove(key);
            return null;
          case 'deleteAll':
            secureStore.clear();
            return null;
          default:
            return null;
        }
      });

      SharedPreferences.setMockInitialValues({});
      await SharedPrefsService.init();

      await SharedPrefsService.saveLoginResponse(
        LoginModel(
          status: 200,
          message: 'Success',
          tokens: Tokens(
            accessToken: 'expired_access_token',
            refreshToken: 'valid_refresh_token',
          ),
          profileDetail: ProfileDetail(
            loginID: 'super-admin',
            mobileNo: '9876543210',
          ),
        ),
      );

      originalAdapter = ApiClient.instance.dio.httpClientAdapter;
    });

    tearDown(() {
      ApiClient.instance.dio.httpClientAdapter = originalAdapter;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(secureStorageChannel, null);
      Get.reset();
    });

    test(
        'calls RegenerateAccessToken with static payload on 401 and retries',
        () async {
      int refreshCalls = 0;
      Map<String, dynamic>? capturedRefreshBody;
      String? retriedAuthHeader;

      ApiClient.instance.dio.httpClientAdapter =
          _MockHttpClientAdapter((options, _) async {
        if (options.uri.toString().contains('RegenerateAccessToken')) {
          refreshCalls++;
          capturedRefreshBody = Map<String, dynamic>.from(options.data as Map);
          return _jsonResponse({
            'Status': 200,
            'Code': 'S',
            'Message': 'Token regenerated',
            'Tokens': {
              'AccessToken': 'new_access_token',
              'RefreshToken': 'new_refresh_token',
            },
          }, 200);
        }

        final auth = options.headers['Authorization']?.toString();
        if (auth == 'Bearer expired_access_token') {
          return _jsonResponse({'Status': 401, 'Message': 'Unauthorized'}, 200);
        }

        retriedAuthHeader = auth;
        return _jsonResponse({'Status': 200, 'Code': 'S', 'data': 'ok'}, 200);
      });

      final response = await ApiClient.instance.dio.post(
        ApiEndpoints.getAttendanceStatus,
        data: {'LoginID': 'test'},
      );

      expect(response.statusCode, 200);
      expect(refreshCalls, 1);
      expect(retriedAuthHeader, 'Bearer new_access_token');
      final aes = AESENCRYPTION();
      expect(
        aes.aesdecryption(enryptedvlue: capturedRefreshBody!['LoginID']),
        'super-admin',
      );
      expect(
        aes.aesdecryption(enryptedvlue: capturedRefreshBody!['MobileNo']),
        '9876543210',
      );
      expect(
        aes.aesdecryption(enryptedvlue: capturedRefreshBody!['RefreshToken']),
        'valid_refresh_token',
      );
      expect(capturedRefreshBody!['Flag'], 'iDdPM/hlyTTjweL9fJDjrg==');

      expect(await SecureStorageService.getAccessToken(), 'new_access_token');
      expect(await SecureStorageService.getRefreshToken(), 'new_refresh_token');
    });

    test('queues concurrent 401 requests behind a single refresh call',
        () async {
      int refreshCalls = 0;
      final List<String?> retriedHeaders = [];

      ApiClient.instance.dio.httpClientAdapter =
          _MockHttpClientAdapter((options, _) async {
        if (options.uri.toString().contains('RegenerateAccessToken')) {
          refreshCalls++;
          await Future<void>.delayed(const Duration(milliseconds: 50));
          return _jsonResponse({
            'Status': 200,
            'Code': 'S',
            'Tokens': {
              'AccessToken': 'queued_new_token',
              'RefreshToken': 'queued_new_rt',
            },
          }, 200);
        }

        final auth = options.headers['Authorization']?.toString();
        if (auth == 'Bearer expired_access_token') {
          return _jsonResponse({'Status': 401, 'Message': 'Unauthorized'}, 200);
        }

        retriedHeaders.add(auth);
        return _jsonResponse({'Status': 200, 'Code': 'S'}, 200);
      });

      final results = await Future.wait([
        ApiClient.instance.dio.post(ApiEndpoints.getAttendanceStatus),
        ApiClient.instance.dio.post(ApiEndpoints.uLBNameList),
        ApiClient.instance.dio.post(ApiEndpoints.uLBWiseProgressList),
      ]);

      expect(refreshCalls, 1);
      expect(results.every((r) => r.statusCode == 200), isTrue);
      expect(retriedHeaders.length, 3);
      expect(
        retriedHeaders.every((h) => h == 'Bearer queued_new_token'),
        isTrue,
      );
    });

    testWidgets(
        'clears auth storage and redirects to login when refresh fails',
        (tester) async {
      await tester.pumpWidget(
        GetMaterialApp(
          initialRoute: '/dummy',
          getPages: [
            GetPage(
              name: '/dummy',
              page: () => const Scaffold(body: Text('Dummy')),
            ),
            GetPage(
              name: Routes.login,
              page: () => const Scaffold(body: Text('Login Screen')),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();

      int refreshCalls = 0;
      ApiClient.instance.dio.httpClientAdapter =
          _MockHttpClientAdapter((options, _) async {
        if (options.uri.toString().contains('RegenerateAccessToken')) {
          refreshCalls++;
          return _jsonResponse({
            'Status': 401,
            'Code': 'E',
            'Message': 'Refresh token expired.',
          }, 200);
        }
        return _jsonResponse({'Status': 401, 'Message': 'Unauthorized'}, 200);
      });

      await tester.runAsync(() async {
        final res =
            await ApiClient.instance.dio.post(ApiEndpoints.getAttendanceStatus);
        expect(res.data['Status'], 401);
      });
      await tester.pumpAndSettle();

      expect(refreshCalls, 1);
      expect(SharedPrefsService.isLoggedIn, isFalse);
      expect(await SecureStorageService.getAccessToken(), isNull);
      expect(await SecureStorageService.getRefreshToken(), isNull);
      expect(Get.currentRoute, Routes.login);
      expect(find.text('Login Screen'), findsOneWidget);
    });

    test('reuses latest stored token without regenerating when already updated',
        () async {
      int refreshCalls = 0;
      String? retriedAuthHeader;

      ApiClient.instance.dio.httpClientAdapter =
          _MockHttpClientAdapter((options, _) async {
        if (options.uri.toString().contains('RegenerateAccessToken')) {
          refreshCalls++;
          return _jsonResponse({'Status': 200}, 200);
        }

        final auth = options.headers['Authorization']?.toString();
        if (auth == 'Bearer stale_token') {
          // Simulate another request having already updated SecureStorage
          await SecureStorageService.saveTokens(
            accessToken: 'already_refreshed_token',
            refreshToken: 'valid_refresh_token',
          );
          return _jsonResponse({'Status': 401, 'Message': 'Unauthorized'}, 200);
        }

        retriedAuthHeader = auth;
        return _jsonResponse({'Status': 200, 'Code': 'S'}, 200);
      });

      final response = await ApiClient.instance.dio.post(
        ApiEndpoints.getAttendanceStatus,
        options: Options(headers: {'Authorization': 'Bearer stale_token'}),
      );

      expect(response.statusCode, 200);
      expect(refreshCalls, 0);
      expect(retriedAuthHeader, 'Bearer already_refreshed_token');
    });

    testWidgets(
        'clears session and redirects to login when token refresh returns 500 error',
        (tester) async {
      await tester.pumpWidget(
        GetMaterialApp(
          initialRoute: '/dummy',
          getPages: [
            GetPage(
              name: '/dummy',
              page: () => const Scaffold(body: Text('Dummy')),
            ),
            GetPage(
              name: Routes.login,
              page: () => const Scaffold(body: Text('Login Screen')),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();

      ApiClient.instance.dio.httpClientAdapter =
          _MockHttpClientAdapter((options, _) async {
        if (options.uri.toString().contains('RegenerateAccessToken')) {
          return _jsonResponse({'Status': 500, 'Message': 'Server down'}, 500);
        }
        return _jsonResponse({'Status': 401, 'Message': 'Unauthorized'}, 200);
      });

      await tester.runAsync(() async {
        final res =
            await ApiClient.instance.dio.post(ApiEndpoints.getAttendanceStatus);
        expect(res.data['Status'], 401);
      });
      await tester.pumpAndSettle();

      expect(SharedPrefsService.isLoggedIn, isFalse);
      expect(await SecureStorageService.getAccessToken(), isNull);
      expect(Get.currentRoute, Routes.login);
      expect(find.text('Login Screen'), findsOneWidget);
    });
  });
}
