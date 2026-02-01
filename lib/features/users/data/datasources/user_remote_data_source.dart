import '../../../../core/network/api_service.dart';
import '../models/user_model.dart';

abstract class UserRemoteDataSource {
  Future<List<UserModel>> getUsers();
  Future<UserModel> getUserById(int id);
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final ApiService apiService;

  UserRemoteDataSourceImpl(this.apiService);

  @override
  Future<List<UserModel>> getUsers() async {
    final data = await apiService.getList('/users');
    return data.map((json) => UserModel.fromJson(json)).toList();
  }

  @override
  Future<UserModel> getUserById(int id) async {
    final data = await apiService.get('/users/$id');
    return UserModel.fromJson(data);
  }
}