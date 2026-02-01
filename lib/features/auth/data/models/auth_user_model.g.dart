// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuthUserModelImpl _$$AuthUserModelImplFromJson(Map<String, dynamic> json) =>
    _$AuthUserModelImpl(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      userType: json['userType'] as String,
      businessName: json['businessName'] as String?,
      category: json['category'] as String?,
      phone: json['phone'] as String?,
      socialHandles: (json['socialHandles'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ),
      followerCounts: (json['followerCounts'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ),
    );

Map<String, dynamic> _$$AuthUserModelImplToJson(_$AuthUserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'name': instance.name,
      'userType': instance.userType,
      'businessName': instance.businessName,
      'category': instance.category,
      'phone': instance.phone,
      'socialHandles': instance.socialHandles,
      'followerCounts': instance.followerCounts,
    };
