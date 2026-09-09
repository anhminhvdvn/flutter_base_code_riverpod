// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  id: json['id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  gender: json['gender'] as String? ?? '',
  interests:
      (json['interests'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  image: json['image'] as String? ?? '',
  avatar: json['avatar'] as String? ?? '',
  enrolledCoursesCount: (json['enrolledCoursesCount'] as num?)?.toInt() ?? 0,
  completedCoursesCount: (json['completedCoursesCount'] as num?)?.toInt() ?? 0,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'gender': instance.gender,
      'interests': instance.interests,
      'image': instance.image,
      'avatar': instance.avatar,
      'enrolledCoursesCount': instance.enrolledCoursesCount,
      'completedCoursesCount': instance.completedCoursesCount,
      'created_at': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
