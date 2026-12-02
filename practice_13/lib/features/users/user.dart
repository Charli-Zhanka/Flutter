class Geo {
  const Geo({required this.lat, required this.lng});

  final double lat;
  final double lng;

  factory Geo.fromJson(Map<String, dynamic> j) => Geo(
    lat: double.parse(j['lat'] as String),
    lng: double.parse(j['lng'] as String),
  );

  Map<String, dynamic> toJson() => {'lat': '$lat', 'lng': '$lng'};
}

class Address {
  const Address({required this.city, required this.geo});

  final String city;
  final Geo geo;

  factory Address.fromJson(Map<String, dynamic> j) {
    final geo = j['geo'] as Map<String, dynamic>?;
    return Address(
      city: j['city'] as String? ?? '',
      geo: geo == null ? const Geo(lat: 0, lng: 0) : Geo.fromJson(geo),
    );
  }

  Map<String, dynamic> toJson() => {'city': city, 'geo': geo.toJson()};
}

class User {
  const User({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.website,
    required this.address,
  });

  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String website;
  final Address address;

  String get city => address.city;

  factory User.fromJson(Map<String, dynamic> j) {
    return User(
      id: j['id'] as int? ?? 0,
      name: j['name'] as String? ?? '',
      username: j['username'] as String? ?? '',
      email: j['email'] as String? ?? '',
      phone: j['phone'] as String? ?? '',
      website: j['website'] as String? ?? '',
      address: Address.fromJson(j['address'] as Map<String, dynamic>? ?? const {}),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'username': username,
    'email': email,
    'phone': phone,
    'website': website,
    'address': address.toJson(),
  };

  String get phoneDigits =>
      phone.split('x').first.replaceAll(RegExp(r'\D'), '');
}