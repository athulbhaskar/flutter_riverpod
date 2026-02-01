import '../entities/auth_user.dart';

abstract class AuthRepository {
  Future<AuthUser> register({
    required String email,
    required String password,
    required String name,
    required UserType userType,
    String? businessName,
    String? category,
    String? phone,
    Map<String, String>? socialHandles,
    Map<String, String>? followerCounts,
  });

  Future<AuthUser> login(String email, String password);
  Future<void> logout();
  Future<AuthUser?> getCurrentUser();
}
