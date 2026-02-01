import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/auth_user.dart';

part 'auth_user_model.freezed.dart';
part 'auth_user_model.g.dart';

@freezed
class AuthUserModel with _$AuthUserModel {
  const factory AuthUserModel({
    required String id,
    required String email,
    required String name,
    required String userType,
    String? businessName,
    String? category,
    String? phone,
    Map<String, String>? socialHandles,
    Map<String, String>? followerCounts,
  }) = _AuthUserModel;

  factory AuthUserModel.fromJson(Map<String, dynamic> json) =>
      _$AuthUserModelFromJson(json);
}

extension AuthUserModelX on AuthUserModel {
  AuthUser toEntity() {
    return AuthUser(
      id: id,
      email: email,
      name: name,
      userType: userType == 'business'
          ? UserType.business
          : UserType.influencer,
      businessName: businessName,
      category: category,
      phone: phone,
      socialHandles: socialHandles,
      followerCounts: followerCounts,
    );
  }
}
