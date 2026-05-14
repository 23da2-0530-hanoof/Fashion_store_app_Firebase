import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';

class ProductRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<ProductModel>> getProducts() {
    return _firestore.collection('products').snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => ProductModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  Stream<List<ProductModel>> getFeaturedProducts() {
    return _firestore
        .collection('products')
        .where('isFeatured', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => ProductModel.fromMap(doc.data(), doc.id))
              .toList();
        });
  }

  Future<ProductModel?> getProductById(String id) async {
    print('ProductRepository: Querying Firestore for products/$id');
    final doc = await _firestore.collection('products').doc(id).get();
    if (doc.exists) {
      print('ProductRepository: Document found for $id');
      return ProductModel.fromMap(doc.data()!, doc.id);
    }
    print('ProductRepository: Document NOT found for $id');
    return null;
  }

  Future<List<ProductModel>> getProductsByIds(List<String> ids) async {
    if (ids.isEmpty) return [];

    List<ProductModel> products = [];
    for (var i = 0; i < ids.length; i += 10) {
      final chunk = ids.sublist(i, i + 10 > ids.length ? ids.length : i + 10);
      final querySnapshot = await _firestore
          .collection('products')
          .where(FieldPath.documentId, whereIn: chunk)
          .get();
      products.addAll(
        querySnapshot.docs.map(
          (doc) => ProductModel.fromMap(doc.data(), doc.id),
        ),
      );
    }
    return products;
  }
}
