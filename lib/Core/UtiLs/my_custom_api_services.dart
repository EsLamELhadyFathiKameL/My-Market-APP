import 'package:dio/dio.dart';
import 'package:my_market_app/my_custom_sensitive_data.dart';

class MyCustomApiServices {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: "https://hyczfsjgjgrkwdptlasy.supabase.co/rest/v1/",
      headers: {"apiKey": kAnonKey, "Authorization": "Bearer $kAnonKey"},
    ),
  );
  // Get Request
  Future<Response> myCustomGetDataMethod({required String path}) async {
    return await dio.get(path);
  }

  Future<Response> myCustomGetAdminDataMethod({
    required String path,
    required String token,
  }) async {
    return await dio.get(
      path,
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  // Post Request
  Future<Response> myCustomPostDataMethod({
    required String path,
    required Map<String, dynamic> data,
  }) async {
    return await dio.post(path, data: data);
  }

  Future<Response> myCustomPostAdminDataMethod({
    required String path,
    required Map<String, dynamic> data,
    required String token,
  }) async {
    return await dio.post(
      path,
      data: data,
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  // Patch Request
  Future<Response> myCustomPatchDataMethod({
    required String path,
    required Map<String, dynamic> data,
  }) async {
    return await dio.patch(path, data: data);
  }

  Future<Response> myCustomPatchAdminDataMethod({
    required String path,
    required Map<String, dynamic> data,
    required String token,
  }) async {
    return await dio.patch(
      path,
      data: data,
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  // DeLete Request
  Future<Response> myCustomDeLeteDataMethod({required String path}) async {
    return await dio.delete(path);
  }

  Future<Response> myCustomDeLeteAdminDataMethod({
    required String path,
    String? token,
  }) async {
    return await dio.delete(
      path,
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  final Dio authDio = Dio(
    BaseOptions(
      baseUrl: "https://hyczfsjgjgrkwdptlasy.supabase.co/auth/v1/",
      headers: {"apiKey": kAnonKey},
    ),
  );
  // Sign Up Request
  Future<Response> myCustomSignUpMethod({
    required String endPoint,
    required Map<String, dynamic> data,
  }) async {
    return await authDio.post(endPoint, data: data);
  }

  // Sign In Request
  Future<Response> myCustomSignInMethod({
    required String endPoint,
    required Map<String, dynamic> data,
  }) async {
    return await authDio.post(
      endPoint,
      data: data,
      queryParameters: {"grant_type": "password"},
    );
  }
}
