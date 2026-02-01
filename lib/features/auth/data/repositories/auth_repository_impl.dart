import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../models/auth_user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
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
  }) async {
    final userModel = await remoteDataSource.register(
      email: email,
      password: password,
      name: name,
      userType: userType,
      businessName: businessName,
      category: category,
      phone: phone,
      socialHandles: socialHandles,
      followerCounts: followerCounts,
    );
    return userModel.toEntity();
  }

  @override
  Future<AuthUser> login(String email, String password) async {
    final userModel = await remoteDataSource.login(email, password);
    return userModel.toEntity();
  }

  @override
  Future<void> logout() async {
    // Implement logout logic
  }

  @override
  Future<AuthUser?> getCurrentUser() async {
    // Implement get current user logic
    return null;
  }
}
