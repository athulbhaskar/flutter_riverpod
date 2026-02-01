import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../error/failures.dart';
import 'network_status_provider.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const Duration timeoutDuration = Duration(seconds: 30);
  final http.Client client;
  final Ref ref;

  ApiService({required this.ref, http.Client? client}) : client = client ?? http.Client();

  Future<Map<String, dynamic>> get(String endpoint) async {
    _checkNetworkStatus();
    try {
      final response = await client
          .get(
            Uri.parse('$baseUrl$endpoint'),
            headers: _getHeaders(),
          )
          .timeout(timeoutDuration);
      return _handleResponse(response);
    } on TimeoutException {
      throw const Failure.timeout('Request timeout - please check your connection');
    } on SocketException {
      throw const Failure.network('No internet connection - please check your network');
    } on HttpException catch (e) {
      throw Failure.network('Network error: ${e.message}');
    } on FormatException {
      throw const Failure.server('Invalid response format from server');
    } catch (e) {
      if (e is Failure) rethrow;
      throw Failure.unknown('Unexpected error: ${e.toString()}');
    }
  }

  Future<List<Map<String, dynamic>>> getList(String endpoint) async {
    _checkNetworkStatus();
    try {
      final response = await client
          .get(
            Uri.parse('$baseUrl$endpoint'),
            headers: _getHeaders(),
          )
          .timeout(timeoutDuration);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is List) {
          return List<Map<String, dynamic>>.from(data);
        } else {
          throw const Failure.server('Expected list but got different format');
        }
      } else {
        throw Failure.server(
          _getErrorMessage(response.statusCode),
          statusCode: response.statusCode,
        );
      }
    } on TimeoutException {
      throw const Failure.timeout('Request timeout - please check your connection');
    } on SocketException {
      throw const Failure.network('No internet connection - please check your network');
    } on HttpException catch (e) {
      throw Failure.network('Network error: ${e.message}');
    } on FormatException {
      throw const Failure.server('Invalid response format from server');
    } catch (e) {
      if (e is Failure) rethrow;
      throw Failure.unknown('Unexpected error: ${e.toString()}');
    }
  }

  Future<Map<String, dynamic>> post(String endpoint, Map<String, dynamic> data) async {
    _checkNetworkStatus();
    try {
      final response = await client
          .post(
            Uri.parse('$baseUrl$endpoint'),
            headers: _getHeaders(),
            body: json.encode(data),
          )
          .timeout(timeoutDuration);
      return _handleResponse(response);
    } on TimeoutException {
      throw const Failure.timeout('Request timeout - please check your connection');
    } on SocketException {
      throw const Failure.network('No internet connection - please check your network');
    } on HttpException catch (e) {
      throw Failure.network('Network error: ${e.message}');
    } on FormatException {
      throw const Failure.server('Invalid response format from server');
    } catch (e) {
      if (e is Failure) rethrow;
      throw Failure.unknown('Unexpected error: ${e.toString()}');
    }
  }

  void _checkNetworkStatus() {
    final networkStatus = ref.read(networkStatusProvider);
    if (networkStatus == NetworkStatus.disconnected) {
      throw const Failure.network('No internet connection');
    }
  }

  Map<String, String> _getHeaders() {
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
  }

  Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      try {
        return json.decode(response.body);
      } on FormatException {
        throw const Failure.server('Invalid JSON response from server');
      }
    } else {
      throw Failure.server(
        _getErrorMessage(response.statusCode),
        statusCode: response.statusCode,
      );
    }
  }

  String _getErrorMessage(int statusCode) {
    switch (statusCode) {
      case 400:
        return 'Bad request - invalid data sent';
      case 401:
        return 'Unauthorized - please login again';
      case 403:
        return 'Forbidden - access denied';
      case 404:
        return 'Resource not found';
      case 408:
        return 'Request timeout';
      case 429:
        return 'Too many requests - please try again later';
      case 500:
        return 'Internal server error - please try again';
      case 502:
        return 'Bad gateway - server is temporarily unavailable';
      case 503:
        return 'Service unavailable - please try again later';
      case 504:
        return 'Gateway timeout - please try again';
      default:
        return 'Server error ($statusCode) - please try again';
    }
  }

  void dispose() {
    client.close();
  }
}