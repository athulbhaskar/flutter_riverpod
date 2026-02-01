import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_service_provider.dart';
import '../../data/datasources/user_remote_data_source.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/repositories/user_repository.dart';
import '../../domain/usecases/get_users.dart';
import '../../domain/usecases/get_user_by_id.dart';

// Data layer providers
final userRemoteDataSourceProvider = Provider<UserRemoteDataSource>(
  (ref) => UserRemoteDataSourceImpl(ref.read(apiServiceProvider)),
);

final userRepositoryProvider = Provider<UserRepository>(
  (ref) => UserRepositoryImpl(ref.read(userRemoteDataSourceProvider)),
);

// Use case providers
final getUsersUseCaseProvider = Provider<GetUsers>(
  (ref) => GetUsers(ref.read(userRepositoryProvider)),
);

final getUserByIdUseCaseProvider = Provider<GetUserById>(
  (ref) => GetUserById(ref.read(userRepositoryProvider)),
);