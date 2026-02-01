import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/user.dart';
import 'user_providers.dart';

class UsersNotifier extends AsyncNotifier<List<User>> {
  @override
  Future<List<User>> build() async {
    return _fetchUsers();
  }

  Future<List<User>> _fetchUsers() async {
    try {
      final getUsersUseCase = ref.read(getUsersUseCaseProvider);
      return await getUsersUseCase();
    } on Failure {
      rethrow;
    } catch (e) {
      throw Failure.unknown('Failed to fetch users: ${e.toString()}');
    }
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_fetchUsers);
  }

  Future<void> retry() async {
    if (state.hasError) {
      await refresh();
    }
  }

  // Add user optimistically
  void addUserOptimistically(User user) {
    if (state.hasValue) {
      state = AsyncValue.data([...state.value!, user]);
    }
  }

  // Remove user optimistically
  void removeUserOptimistically(int userId) {
    if (state.hasValue) {
      final updatedUsers = state.value!.where((user) => user.id != userId).toList();
      state = AsyncValue.data(updatedUsers);
    }
  }
}

final usersNotifierProvider = AsyncNotifierProvider<UsersNotifier, List<User>>(
  () => UsersNotifier(),
);