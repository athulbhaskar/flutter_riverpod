import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_user.freezed.dart';

enum UserType { business, influencer }

@freezed
class AuthUser with _$AuthUser {
  const factory AuthUser({
    required String id,
    required String email,
    required String name,
    required UserType userType,
    String? businessName,
    String? category,
    String? phone,
    Map<String, String>? socialHandles,
    Map<String, String>? followerCounts,
  }) = _AuthUser;
}
