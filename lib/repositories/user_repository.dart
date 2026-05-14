import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../models/user_model.dart';
import '../models/address_model.dart';
import '../models/payment_method_model.dart';

class UserRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<UserModel?> getUser(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (doc.exists) {
      return UserModel.fromMap(doc.data()!, uid);
    }
    return null;
  }

  Future<void> createUser(UserModel user) async {
    await _firestore.collection('users').doc(user.uid).set(user.toMap());
  }

  Future<void> updateProfile(String uid, Map<String, dynamic> data) async {
    await _firestore
        .collection('users')
        .doc(uid)
        .set(data, SetOptions(merge: true));
  }

  Future<String> uploadProfilePicture(String uid, Uint8List imageBytes) async {
    try {
      debugPrint('Uploading profile picture for user: $uid');
      final ref = _storage.ref().child('profile_pics').child('$uid.jpg');

      final uploadTask = await ref
          .putData(imageBytes)
          .timeout(const Duration(seconds: 30));

      final url = await ref.getDownloadURL();
      debugPrint('Upload successful. URL: $url');

      await updateProfile(uid, {'profilePicUrl': url});
      return url;
    } catch (e) {
      debugPrint('Error in uploadProfilePicture: $e');
      rethrow;
    }
  }

  Future<void> addAddress(String uid, AddressModel address) async {
    final user = await getUser(uid);
    if (user != null) {
      final addresses = List<AddressModel>.from(user.addresses);
      if (address.isDefault) {
        for (var i = 0; i < addresses.length; i++) {
          addresses[i] = AddressModel(
            id: addresses[i].id,
            name: addresses[i].name,
            street: addresses[i].street,
            city: addresses[i].city,
            zip: addresses[i].zip,
            phone: addresses[i].phone,
            type: addresses[i].type,
            isDefault: false,
          );
        }
      }
      addresses.add(address);
      await updateProfile(uid, {
        'addresses': addresses.map((a) => a.toMap()).toList(),
      });
    }
  }

  Future<void> updateAddress(String uid, AddressModel updatedAddress) async {
    final user = await getUser(uid);
    if (user != null) {
      final addresses = List<AddressModel>.from(user.addresses);
      final index = addresses.indexWhere((a) => a.id == updatedAddress.id);
      if (index != -1) {
        if (updatedAddress.isDefault) {
          for (var i = 0; i < addresses.length; i++) {
            addresses[i] = AddressModel(
              id: addresses[i].id,
              name: addresses[i].name,
              street: addresses[i].street,
              city: addresses[i].city,
              zip: addresses[i].zip,
              phone: addresses[i].phone,
              type: addresses[i].type,
              isDefault: false,
            );
          }
        }
        addresses[index] = updatedAddress;
        await updateProfile(uid, {
          'addresses': addresses.map((a) => a.toMap()).toList(),
        });
      }
    }
  }

  Future<void> removeAddress(String uid, String addressId) async {
    final user = await getUser(uid);
    if (user != null) {
      final addresses = List<AddressModel>.from(user.addresses);
      addresses.removeWhere((a) => a.id == addressId);
      await updateProfile(uid, {
        'addresses': addresses.map((a) => a.toMap()).toList(),
      });
    }
  }

  Future<void> addPaymentMethod(
    String uid,
    PaymentMethodModel paymentMethod,
  ) async {
    final user = await getUser(uid);
    if (user != null) {
      final paymentMethods = List<PaymentMethodModel>.from(user.paymentMethods);
      if (paymentMethod.isDefault) {
        for (var i = 0; i < paymentMethods.length; i++) {
          paymentMethods[i] = PaymentMethodModel(
            id: paymentMethods[i].id,
            cardHolderName: paymentMethods[i].cardHolderName,
            cardNumberLast4: paymentMethods[i].cardNumberLast4,
            expiryDate: paymentMethods[i].expiryDate,
            cardType: paymentMethods[i].cardType,
            isDefault: false,
          );
        }
      }
      paymentMethods.add(paymentMethod);
      await updateProfile(uid, {
        'paymentMethods': paymentMethods.map((p) => p.toMap()).toList(),
      });
    }
  }

  Future<void> removePaymentMethod(String uid, String paymentMethodId) async {
    final user = await getUser(uid);
    if (user != null) {
      final paymentMethods = List<PaymentMethodModel>.from(user.paymentMethods);
      paymentMethods.removeWhere((p) => p.id == paymentMethodId);
      await updateProfile(uid, {
        'paymentMethods': paymentMethods.map((p) => p.toMap()).toList(),
      });
    }
  }

  Future<void> toggleWishlist(String uid, String productId) async {
    final user = await getUser(uid);
    if (user != null) {
      final wishlist = List<String>.from(user.wishlist);
      if (wishlist.contains(productId)) {
        wishlist.remove(productId);
      } else {
        wishlist.add(productId);
      }
      await updateProfile(uid, {'wishlist': wishlist});
    }
  }
}
