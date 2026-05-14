import 'address_model.dart';
import 'payment_method_model.dart';

class UserModel {
  final String uid;
  final String email;
  final String fullName;
  final String? profilePicUrl;
  final List<AddressModel> addresses;
  final List<PaymentMethodModel> paymentMethods;
  final List<String> wishlist;

  UserModel({
    required this.uid,
    required this.email,
    required this.fullName,
    this.profilePicUrl,
    this.addresses = const [],
    this.paymentMethods = const [],
    this.wishlist = const [],
  });

  factory UserModel.fromMap(Map<String, dynamic> map, String uid) {
    var addressList = (map['addresses'] as List? ?? [])
        .map((a) => AddressModel.fromMap(a as Map<String, dynamic>, ''))
        .toList();

    var paymentList = (map['paymentMethods'] as List? ?? [])
        .map((p) => PaymentMethodModel.fromMap(p as Map<String, dynamic>, ''))
        .toList();

    return UserModel(
      uid: uid,
      email: map['email'] ?? '',
      fullName: map['fullName'] ?? '',
      profilePicUrl: map['profilePicUrl'],
      addresses: addressList,
      paymentMethods: paymentList,
      wishlist: List<String>.from(map['wishlist'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'fullName': fullName,
      'profilePicUrl': profilePicUrl,
      'addresses': addresses.map((a) => a.toMap()).toList(),
      'paymentMethods': paymentMethods.map((p) => p.toMap()).toList(),
      'wishlist': wishlist,
    };
  }
}
