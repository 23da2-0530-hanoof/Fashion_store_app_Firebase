import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../repositories/product_repository.dart';

class ProductProvider extends ChangeNotifier {
  final ProductRepository _productRepository;

  ProductProvider(this._productRepository);

  Stream<List<ProductModel>> get allProducts =>
      _productRepository.getProducts();
  Stream<List<ProductModel>> get featuredProducts =>
      _productRepository.getFeaturedProducts();

  Future<ProductModel?> getProductById(String id) {
    print('ProductProvider: Fetching product with ID: $id');
    return _productRepository.getProductById(id);
  }

  Future<List<ProductModel>> getProductsByIds(List<String> ids) {
    return _productRepository.getProductsByIds(ids);
  }
}
