import 'package:flutter_test/flutter_test.dart';
import 'package:freezed_basics/models/address.dart';
import 'package:freezed_basics/models/user.dart';

void main() {
  const address = Address(city: 'Taraz', street: 'Tole bi 12');
  const user = User(
    id: 1,
    name: 'Magzhan Serik',
    email: 'm@example.com',
    address: address,
  );

  test('два объекта с одинаковыми полями равны', () {
    expect(user, const User(id: 1, name: 'Magzhan Serik', email: 'm@example.com', address: address));
  });

  test('copyWith меняет только нужное поле', () {
    final online = user.copyWith(isOnline: true);
    expect(online.isOnline, true);
    expect(online.name, user.name);
    expect(user.isOnline, false);
  });

  test('toJson / fromJson', () {
    final json = user.toJson();
    expect(json['favourite_colors'], isEmpty);
    expect((json['address'] as Map)['city'], 'Taraz');
    expect(User.fromJson(json), user);
  });

  test('свой геттер initials', () {
    expect(user.initials, 'MS');
  });
}
