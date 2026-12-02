import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:practice_13/features/users/user.dart';

void main() {
  const sampleJson = '''
{
  "id": 1,
  "name": "Leanne Graham",
  "username": "Bret",
  "email": "Sincere@april.biz",
  "phone": "1-770-736-8031 x56442",
  "website": "hildegard.org",
  "address": {
    "city": "Gwenborough",
    "geo": {
      "lat": "-37.3159",
      "lng": "81.1496"
    }
  }
}
''';

  test('parses valid user json with city and geo lat', () {
    final map = jsonDecode(sampleJson) as Map<String, dynamic>;
    final user = User.fromJson(map);

    expect(user.name, 'Leanne Graham');
    expect(user.city, 'Gwenborough');
    expect(user.address.geo.lat, -37.3159);
  });

  test('throws TypeError when id is a string', () {
    final map = jsonDecode(sampleJson) as Map<String, dynamic>
      ..['id'] = '1';

    expect(() => User.fromJson(map), throwsA(isA<TypeError>()));
  });

  test('Geo.fromJson throws TypeError when lat is not a String', () {
    final badGeo = <String, dynamic>{
      'lat': -37.3159,
      'lng': '81.1496',
    };

    expect(() => Geo.fromJson(badGeo), throwsA(isA<TypeError>()));
  });
}