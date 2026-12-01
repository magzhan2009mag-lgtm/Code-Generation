import 'package:freezed_annotation/freezed_annotation.dart';

import 'address.dart';

part 'user.freezed.dart';
part 'user.g.dart';

/// Freezed сам генерирует: copyWith, ==, hashCode, toString, fromJson/toJson.
@freezed
abstract class User with _$User {
  // Приватный конструктор нужен, чтобы добавить свои геттеры и методы.
  const User._();

  const factory User({
    required int id,
    required String name,
    required String email,
    required Address address,
    @Default(false) bool isOnline,
    @JsonKey(name: 'favourite_colors') @Default(<String>[]) List<String> favouriteColors,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  String get initials => name
      .split(' ')
      .where((part) => part.isNotEmpty)
      .take(2)
      .map((part) => part[0].toUpperCase())
      .join();
}
