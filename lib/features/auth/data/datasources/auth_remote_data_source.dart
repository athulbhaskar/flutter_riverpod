import 'package:http/http.dart' as http;
import '../models/auth_user_model.dart';
import '../../domain/entities/auth_user.dart';
import '../../../../core/error/failures.dart';

class AuthRemoteDataSource {
  final http.Client client;
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  AuthRemoteDataSource({required this.client});

  Future<AuthUserModel> register({
    required String email,
    required String password,
    required String name,
    required UserType userType,
    String? businessName,
    String? category,
    String? phone,
    Map<String, String>? socialHandles,
    Map<String, String>? followerCounts,
  }) async {
    try {
      // Simulate API call with realistic delay
      await Future.delayed(const Duration(seconds: 2));

      // Simulate email validation
      if (!_isValidEmail(email)) {
        throw const Failure.validation('Invalid email format');
      }

      // Simulate password validation
      if (password.length < 6) {
        throw const Failure.validation(
          'Password must be at least 6 characters',
        );
      }

      // Simulate existing user check
      if (email == 'existing@example.com') {
        throw const Failure.server('User already exists', statusCode: 409);
      }

      // Mock successful registration
      final userData = {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'email': email,
        'name': name,
        'userType': userType.name,
        'businessName': businessName,
        'category': category,
        'phone': phone,
        'socialHandles': socialHandles,
        'followerCounts': followerCounts,
      };

      return AuthUserModel.fromJson(userData);
    } on Failure {
      rethrow;
    } catch (e) {
      throw const Failure.server('Registration failed');
    }
  }

  Future<AuthUserModel> login(String email, String password) async {
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // Simulate login validation
      if (!_isValidEmail(email)) {
        throw const Failure.validation('Invalid email format');
      }

      if (password.isEmpty) {
        throw const Failure.validation('Password is required');
      }

      // Check for Business Demo Credentials
      if (email == 'test@example.com' && password == 'password') {
        final userData = {
          'id': '1',
          'email': email,
          'name': 'Business Demo User',
          'userType': 'business',
          'businessName': 'Demo Corp',
          'category': 'Technology',
          'phone': '+1234567890',
        };
        return AuthUserModel.fromJson(userData);
      }

      // Check for Influencer Demo Credentials
      if (email == 'influencer@example.com' && password == 'influencer123') {
        final userData = {
          'id': '2',
          'email': email,
          'name': 'Influencer Demo User',
          'userType': 'influencer',
          'businessName': null,
          'category': 'Lifestyle',
          'phone': '+0987654321',
        };
        return AuthUserModel.fromJson(userData);
      }

      // Check for General/Other Valid Format (Optional: Allow any "demo" email for testing?)
      // For now, fail other credentials to match the "Demo" experience
      throw const Failure.server('Invalid credentials', statusCode: 401);
    } on Failure {
      rethrow;
    } catch (e) {
      throw const Failure.server('Login failed');
    }
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
}
