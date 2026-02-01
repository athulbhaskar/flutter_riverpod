import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/user.dart';
import 'user_providers.dart';
import 'users_notifier.dart';

// Legacy providers for backward compatibility
final usersProvider = FutureProvider<List<User>>((ref) async {
  try {
    final getUsersUseCase = ref.read(getUsersUseCaseProvider);
    return await getUsersUseCase();
  } on Failure {
    rethrow;
  } catch (e) {
    throw Failure.unknown('An unexpected error occurred: ${e.toString()}');
  }
});

final userByIdProvider = FutureProvider.family<User, int>((ref, id) async {
  try {
    final getUserByIdUseCase = ref.read(getUserByIdUseCaseProvider);
    return await getUserByIdUseCase(id);
  } on Failure {
    rethrow;
  } catch (e) {
    throw Failure.unknown('Failed to fetch user: ${e.toString()}');
  }
});

// Enhanced state provider with caching
final usersCacheProvider = StateProvider<List<User>?>((ref) => null);

// Search functionality
final userSearchProvider = StateProvider<String>((ref) => '');

// Loading state for individual operations
final userOperationLoadingProvider = StateProvider<bool>((ref) => false);

// Last refresh timestamp for cache invalidation
final lastRefreshProvider = StateProvider<DateTime?>((ref) => null);

// Cache duration (5 minutes)
const cacheDuration = Duration(minutes: 5);

// Check if cache is valid
final isCacheValidProvider = Provider<bool>((ref) {
  final lastRefresh = ref.watch(lastRefreshProvider);
  if (lastRefresh == null) return false;
  return DateTime.now().difference(lastRefresh) < cacheDuration;
});

final filteredUsersProvider = Provider<AsyncValue<List<User>>>((ref) {
  final usersAsync = ref.watch(usersNotifierProvider);
  final searchQuery = ref.watch(userSearchProvider);
  
  return usersAsync.when(
    data: (users) {
      if (searchQuery.isEmpty) {
        return AsyncValue.data(users);
      }
      final filtered = users.where((user) {
        final query = searchQuery.toLowerCase();
        return user.name.toLowerCase().contains(query) ||
               user.email.toLowerCase().contains(query) ||
               user.phone.toLowerCase().contains(query);
      }).toList();
      return AsyncValue.data(filtered);
    },
    loading: () => const AsyncValue.loading(),
    error: (error, stack) => AsyncValue.error(error, stack),
  );
});

// User statistics provider
final userStatsProvider = Provider<Map<String, int>>((ref) {
  final usersAsync = ref.watch(usersNotifierProvider);
  
  return usersAsync.when(
    data: (users) => {
      'total': users.length,
      'withPhone': users.where((u) => u.phone.isNotEmpty).length,
      'domains': users.map((u) => u.email.split('@').last).toSet().length,
    },
    loading: () => {'total': 0, 'withPhone': 0, 'domains': 0},
    error: (error, stack) => {'total': 0, 'withPhone': 0, 'domains': 0},
  );
});