class AddressModel {
  final String id;
  final String name;
  final String street;
  final String city;
  final String zip;
  final String phone;
  final String type; // e.g., 'HOME', 'OFFICE'
  final bool isDefault;

  AddressModel({
    required this.id,
    required this.name,
    required this.street,
    required this.city,
    required this.zip,
    required this.phone,
    required this.type,
    this.isDefault = false,
  });

  factory AddressModel.fromMap(Map<String, dynamic> map, String id) {
    return AddressModel(
      id: id,
      name: map['name'] ?? '',
      street: map['street'] ?? '',
      city: map['city'] ?? '',
      zip: map['zip'] ?? '',
      phone: map['phone'] ?? '',
      type: map['type'] ?? 'HOME',
      isDefault: map['isDefault'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'street': street,
      'city': city,
      'zip': zip,
      'phone': phone,
      'type': type,
      'isDefault': isDefault,
    };
  }
}
