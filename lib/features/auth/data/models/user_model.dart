import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String name,
    required String email,
    @Default('') String gender,
    @Default([]) List<String> interests,
    @Default('') String image,
    @Default('') String avatar,
    @Default(0) int enrolledCoursesCount,
    @Default(0) int completedCoursesCount,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    DateTime? updatedAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
}
