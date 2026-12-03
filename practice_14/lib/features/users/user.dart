class Geo {
  const Geo({required this.lat, required this.lng});

  final double lat;
  final double lng;

  factory Geo.fromJson(Map<String, dynamic> json) {
    if (json['lat'] is! String || json['lng'] is! String) {
      throw TypeError();
    }

    return Geo(lat: double.parse(json['lat']), lng: double.parse(json['lng']));
  }

  Map<String, dynamic> toJson() => {
    'lat': lat.toString(),
    'lng': lng.toString(),
  };
}

class Address {
  const Address({
    this.street = '',
    this.suite = '',
    this.city = '',
    this.zipcode = '',
    this.geo = const Geo(lat: 0, lng: 0),
  });

  final String street;
  final String suite;
  final String city;
  final String zipcode;
  final Geo geo;

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      street: json['street'] ?? '',
      suite: json['suite'] ?? '',
      city: json['city'] ?? '',
      zipcode: json['zipcode'] ?? '',
      geo: json['geo'] == null
          ? const Geo(lat: 0, lng: 0)
          : Geo.fromJson(json['geo']),
    );
  }

  Map<String, dynamic> toJson() => {
    'street': street,
    'suite': suite,
    'city': city,
    'zipcode': zipcode,
    'geo': geo.toJson(),
  };
}

class Company {
  const Company({this.name = '', this.catchPhrase = '', this.bs = ''});

  final String name;
  final String catchPhrase;
  final String bs;

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      name: json['name'] ?? '',
      catchPhrase: json['catchPhrase'] ?? '',
      bs: json['bs'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'catchPhrase': catchPhrase,
    'bs': bs,
  };
}

class User {
  const User({
    this.id,
    required this.name,
    required this.username,
    required this.email,
    this.phone = '',
    this.website = '',
    this.address = const Address(),
    this.company = const Company(),
  });

  final int? id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String website;
  final Address address;
  final Company company;

  String get phoneDigits => phone.replaceAll(RegExp(r'[^0-9+]'), '');

  String get city => address.city;

  factory User.draft({
    required String name,
    required String username,
    required String email,
  }) {
    return User(name: name, username: username, email: email);
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'] ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      website: json['website'] ?? '',
      address: json['address'] == null
          ? const Address()
          : Address.fromJson(json['address']),
      company: json['company'] == null
          ? const Company()
          : Company.fromJson(json['company']),
    );
  }

  Map<String, dynamic> toJson() => {
    if (id != null) 'id': id,
    'name': name,
    'username': username,
    'email': email,
    'phone': phone,
    'website': website,
    'address': address.toJson(),
    'company': company.toJson(),
  };
}
