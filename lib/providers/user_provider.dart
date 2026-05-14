import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../models/address_model.dart';
import '../models/payment_method_model.dart';
import '../repositories/user_repository.dart';

class UserProvider extends ChangeNotifier {
  final UserRepository _userRepository;
  UserModel? _currentUser;
  bool _isLoading = false;
  String? _error;

  UserProvider(this._userRepository);

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void clearError() {
    _error = null;
    notifyListeners();
  }

  Future<void> fetchUser(String uid) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _currentUser = await _userRepository.getUser(uid);
    } catch (e) {
      _error = 'Error fetching user: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateProfile(
    String uid, {
    String? fullName,
    Uint8List? imageBytes,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      if (fullName != null) {
        await _userRepository.updateProfile(uid, {'fullName': fullName});
      }

      if (imageBytes != null) {
        await _userRepository.uploadProfilePicture(uid, imageBytes);
      }

      _currentUser = await _userRepository.getUser(uid);
    } catch (e) {
      _error = 'Error updating profile: $e';
      rethrow; // Rethrow so UI can also catch it
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addAddress(String uid, AddressModel address) async {
    await _userRepository.addAddress(uid, address);
    await fetchUser(uid);
  }

  Future<void> updateAddress(String uid, AddressModel address) async {
    await _userRepository.updateAddress(uid, address);
    await fetchUser(uid);
  }

  Future<void> removeAddress(String uid, String addressId) async {
    await _userRepository.removeAddress(uid, addressId);
    await fetchUser(uid);
  }

  Future<void> addPaymentMethod(
    String uid,
    PaymentMethodModel paymentMethod,
  ) async {
    await _userRepository.addPaymentMethod(uid, paymentMethod);
    await fetchUser(uid);
  }

  Future<void> removePaymentMethod(String uid, String paymentMethodId) async {
    await _userRepository.removePaymentMethod(uid, paymentMethodId);
    await fetchUser(uid);
  }

  Future<void> toggleWishlist(String uid, String productId) async {
    await _userRepository.toggleWishlist(uid, productId);
    await fetchUser(uid);
  }
}
