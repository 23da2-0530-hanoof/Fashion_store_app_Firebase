import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';

class SeedingUtility {
  static Future<bool> seedProducts({bool force = false}) async {
    try {
      final firestore = FirebaseFirestore.instance;
      final collection = firestore.collection('products');

      final snapshot = await collection.limit(1).get();
      if (snapshot.docs.isNotEmpty && !force) {
        debugPrint('Database already seeded.');
        return true;
      }

      if (force) {
        final allDocs = await collection.get();
        for (var doc in allDocs.docs) {
          await doc.reference.delete();
        }
      }

      final products = [
        ProductModel(
          id: '',
          name: 'Silk Evening Dress',
          price: 299.00,
          image:
              'https://images.unsplash.com/photo-1539008835657-9e8e9680c956?w=800&q=80',
          description:
              'A luxurious silk evening dress perfect for special occasions. Features a graceful silhouette and premium finish.',
          sizes: ['S', 'M', 'L'],
          isFeatured: true,
          category: 'Dresses',
        ),
        ProductModel(
          id: '',
          name: 'Floral Summer Dress',
          price: 150.00,
          image:
              'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=800&q=80',
          description:
              'Lightweight floral dress ideal for sunny days. Breathable fabric and vibrant patterns.',
          sizes: ['XS', 'S', 'M', 'L'],
          isFeatured: false,
          category: 'Dresses',
        ),
        ProductModel(
          id: '',
          name: 'Velvet Party Dress',
          price: 180.00,
          image:
              'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=800&q=80',
          description:
              'Stunning velvet dress for evening events. Soft texture with a sophisticated shine.',
          sizes: ['S', 'M', 'L'],
          isFeatured: true,
          category: 'Dresses',
        ),
        ProductModel(
          id: '',
          name: 'Linen Day Dress',
          price: 120.00,
          image:
              'https://images.unsplash.com/photo-1591360236480-4ed861025a18?w=800&q=80',
          description:
              'Simple and elegant linen dress for everyday comfort. Natural fibers for a cool feel.',
          sizes: ['S', 'M', 'L', 'XL'],
          isFeatured: false,
          category: 'Dresses',
        ),
        ProductModel(
          id: '',
          name: 'Satin Wrap Dress',
          price: 210.00,
          image:
              'https://images.unsplash.com/photo-1542295669-28d82355451b?w=800&q=80',
          description:
              'Chic satin wrap dress that flatters all figures. Perfect for brunch or dinner dates.',
          sizes: ['S', 'M', 'L'],
          isFeatured: true,
          category: 'Dresses',
        ),
        ProductModel(
          id: '',
          name: 'Lace Cocktail Dress',
          price: 240.00,
          image:
              'https://images.unsplash.com/photo-1566174053879-31528523f8ae?w=800&q=80',
          description:
              'Intricate lace detailing on a classic cocktail silhouette. A must-have for your wardrobe.',
          sizes: ['XS', 'S', 'M'],
          isFeatured: true,
          category: 'Dresses',
        ),

        ProductModel(
          id: '',
          name: 'Velvet Blouse',
          price: 129.00,
          image:
              'https://images.unsplash.com/photo-1550639525-c97d455acf70?w=800&q=80',
          description:
              'Elegant velvet blouse with soft texture and comfortable fit. Ideal for office or evening wear.',
          sizes: ['XS', 'S', 'M', 'L'],
          isFeatured: false,
          category: 'Tops',
        ),
        ProductModel(
          id: '',
          name: 'Cotton T-Shirt',
          price: 45.00,
          image:
              'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=800&q=80',
          description:
              'Essential cotton t-shirt for daily basics. Soft, durable, and highly versatile.',
          sizes: ['S', 'M', 'L', 'XL', 'XXL'],
          isFeatured: false,
          category: 'Tops',
        ),
        ProductModel(
          id: '',
          name: 'Silk Camisole',
          price: 85.00,
          image:
              'https://images.unsplash.com/photo-1620799140408-edc6dcb6d633?w=800&q=80',
          description:
              'Delicate silk camisole with adjustable straps. A layering piece for any season.',
          sizes: ['XS', 'S', 'M'],
          isFeatured: true,
          category: 'Tops',
        ),
        ProductModel(
          id: '',
          name: 'Oversized Linen Shirt',
          price: 95.00,
          image:
              'https://images.unsplash.com/photo-1598033129183-c4f50c717658?w=800&q=80',
          description:
              'Relaxed fit linen shirt for a casual yet polished look. Breathable and effortlessly cool.',
          sizes: ['S', 'M', 'L', 'XL'],
          isFeatured: false,
          category: 'Tops',
        ),
        ProductModel(
          id: '',
          name: 'Chiffon Ruffle Top',
          price: 75.00,
          image:
              'https://images.unsplash.com/photo-1564584217132-2271feaeb3c5?w=800&q=80',
          description:
              'Light chiffon top with feminine ruffle details. Perfect for warm weather.',
          sizes: ['S', 'M', 'L'],
          isFeatured: true,
          category: 'Tops',
        ),
        ProductModel(
          id: '',
          name: 'Graphic Tee',
          price: 55.00,
          image:
              'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?w=800&q=80',
          description:
              'Trendy graphic tee with unique artwork. Made from premium cotton.',
          sizes: ['S', 'M', 'L'],
          isFeatured: false,
          category: 'Tops',
        ),

        ProductModel(
          id: '',
          name: 'Leather Handbag',
          price: 450.00,
          image:
              'https://images.unsplash.com/photo-1584916201218-f4242ceb4809?w=800&q=80',
          description:
              'High-quality leather handbag with multiple compartments. Durable and stylish for everyday use.',
          sizes: ['One Size'],
          isFeatured: true,
          category: 'Accessories',
        ),
        ProductModel(
          id: '',
          name: 'Silk Scarf',
          price: 65.00,
          image:
              'https://images.unsplash.com/photo-1584030373081-f37b7bb4fa82?w=800&q=80',
          description:
              'Elegant silk scarf with artistic prints. Adds a touch of luxury to any outfit.',
          sizes: ['One Size'],
          isFeatured: false,
          category: 'Accessories',
        ),
        ProductModel(
          id: '',
          name: 'Gold Hoop Earrings',
          price: 120.00,
          image:
              'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?w=800&q=80',
          description:
              'Classic 14k gold hoop earrings. Minimalist design for a timeless appeal.',
          sizes: ['One Size'],
          isFeatured: true,
          category: 'Accessories',
        ),
        ProductModel(
          id: '',
          name: 'Woolen Fedora',
          price: 85.00,
          image:
              'https://images.unsplash.com/photo-1514327605112-b887c0e61c0a?w=800&q=80',
          description:
              'Stylish woolen fedora hat. Perfect for adding a sophisticated touch to your look.',
          sizes: ['S', 'M', 'L'],
          isFeatured: false,
          category: 'Accessories',
        ),
        ProductModel(
          id: '',
          name: 'Leather Belt',
          price: 75.00,
          image:
              'https://images.unsplash.com/photo-1624222247344-550fbad09440?w=800&q=80',
          description:
              'Genuine leather belt with a polished buckle. A durable and essential accessory.',
          sizes: ['S', 'M', 'L', 'XL'],
          isFeatured: false,
          category: 'Accessories',
        ),
        ProductModel(
          id: '',
          name: 'Designer Sunglasses',
          price: 220.00,
          image:
              'https://images.unsplash.com/photo-1513673048123-08505aa67c70?w=800&q=80',
          description:
              'Premium designer sunglasses with UV protection. Modern frame for a bold look.',
          sizes: ['One Size'],
          isFeatured: true,
          category: 'Accessories',
        ),

        ProductModel(
          id: '',
          name: 'Classic Trench Coat',
          price: 399.00,
          image:
              'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=800&q=80',
          description:
              'A timeless trench coat that offers both style and protection from the elements.',
          sizes: ['S', 'M', 'L', 'XL'],
          isFeatured: true,
          category: 'Outerwear',
        ),
        ProductModel(
          id: '',
          name: 'Denim Jacket',
          price: 145.00,
          image:
              'https://images.unsplash.com/photo-1576871333019-220f9343858c?w=800&q=80',
          description:
              'Vintage-inspired denim jacket with a comfortable fit. Great for layering.',
          sizes: ['S', 'M', 'L'],
          isFeatured: false,
          category: 'Outerwear',
        ),
        ProductModel(
          id: '',
          name: 'Leather Biker Jacket',
          price: 499.00,
          image:
              'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=800&q=80',
          description:
              'Edgy leather biker jacket made from premium lambskin. Iconic and durable.',
          sizes: ['S', 'M', 'L', 'XL'],
          isFeatured: true,
          category: 'Outerwear',
        ),
        ProductModel(
          id: '',
          name: 'Wool Overcoat',
          price: 350.00,
          image:
              'https://images.unsplash.com/photo-1539533377285-3012489ce9bc?w=800&q=80',
          description:
              'Long wool overcoat for maximum warmth and elegance during winter.',
          sizes: ['M', 'L', 'XL'],
          isFeatured: true,
          category: 'Outerwear',
        ),
        ProductModel(
          id: '',
          name: 'Puffer Jacket',
          price: 195.00,
          image:
              'https://images.unsplash.com/photo-1544923246-77307dd654ca?w=800&q=80',
          description:
              'Lightweight and warm puffer jacket. Water-resistant and easy to pack.',
          sizes: ['S', 'M', 'L'],
          isFeatured: false,
          category: 'Outerwear',
        ),
        ProductModel(
          id: '',
          name: 'Bomber Jacket',
          price: 160.00,
          image:
              'https://images.unsplash.com/photo-1548629721-849ef9f70df3?w=800&q=80',
          description:
              'Classic bomber jacket with ribbed cuffs and hem. A versatile street-style staple.',
          sizes: ['S', 'M', 'L'],
          isFeatured: false,
          category: 'Outerwear',
        ),

        ProductModel(
          id: '',
          name: 'Pleated Midi Skirt',
          price: 110.00,
          image:
              'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=800&q=80',
          description:
              'Flowy pleated midi skirt in a versatile color. Perfect for pairing with blouses or sweaters.',
          sizes: ['S', 'M', 'L'],
          isFeatured: false,
          category: 'Skirts',
        ),
        ProductModel(
          id: '',
          name: 'Denim Mini Skirt',
          price: 75.00,
          image:
              'https://images.unsplash.com/photo-1582142306909-195724d33ffc?w=800&q=80',
          description:
              'Classic denim mini skirt with a raw hem. A summer wardrobe essential.',
          sizes: ['XS', 'S', 'M', 'L'],
          isFeatured: false,
          category: 'Skirts',
        ),
        ProductModel(
          id: '',
          name: 'Pencil Skirt',
          price: 95.00,
          image:
              'https://images.unsplash.com/photo-1577900232427-18219b9166a0?w=800&q=80',
          description:
              'Sleek pencil skirt for a professional look. High-quality stretch fabric.',
          sizes: ['S', 'M', 'L'],
          isFeatured: true,
          category: 'Skirts',
        ),
        ProductModel(
          id: '',
          name: 'A-Line Maxi Skirt',
          price: 130.00,
          image:
              'https://images.unsplash.com/photo-1583496661160-fb4c88ce35bc?w=800&q=80',
          description:
              'Elegant A-line maxi skirt that flows beautifully. Perfect for casual or dressy occasions.',
          sizes: ['S', 'M', 'L', 'XL'],
          isFeatured: false,
          category: 'Skirts',
        ),
        ProductModel(
          id: '',
          name: 'Leather Mini Skirt',
          price: 180.00,
          image:
              'https://images.unsplash.com/photo-1551163943-3f6a855d1153?w=800&q=80',
          description:
              'Stylish leather mini skirt with a modern edge. Made from soft, premium leather.',
          sizes: ['XS', 'S', 'M'],
          isFeatured: true,
          category: 'Skirts',
        ),
        ProductModel(
          id: '',
          name: 'Satin Slip Skirt',
          price: 115.00,
          image:
              'https://images.unsplash.com/photo-1595076110190-255476595f57?w=800&q=80',
          description:
              'Lustrous satin slip skirt with a bias cut. Effortlessly glamorous.',
          sizes: ['S', 'M', 'L'],
          isFeatured: true,
          category: 'Skirts',
        ),

        ProductModel(
          id: '',
          name: 'Cashmere Sweater',
          price: 250.00,
          image:
              'https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=800&q=80',
          description:
              'Ultra-soft cashmere sweater that provides exceptional warmth and comfort.',
          sizes: ['M', 'L', 'XL'],
          isFeatured: true,
          category: 'Knitwear',
        ),
        ProductModel(
          id: '',
          name: 'Cardigan with Buttons',
          price: 140.00,
          image:
              'https://images.unsplash.com/photo-1620799139507-2a76f79a2f4d?w=800&q=80',
          description:
              'Chunky knit cardigan with statement buttons. Cozy and stylish.',
          sizes: ['S', 'M', 'L'],
          isFeatured: false,
          category: 'Knitwear',
        ),
        ProductModel(
          id: '',
          name: 'Turtleneck Pullover',
          price: 120.00,
          image:
              'https://images.unsplash.com/photo-1611911813524-8e9f42835567?w=800&q=80',
          description:
              'Classic turtleneck pullover in a fine knit. A versatile layering piece.',
          sizes: ['S', 'M', 'L', 'XL'],
          isFeatured: false,
          category: 'Knitwear',
        ),
        ProductModel(
          id: '',
          name: 'Oversized Knit Vest',
          price: 95.00,
          image:
              'https://images.unsplash.com/photo-1608234808654-2a8875ff7fd2?w=800&q=80',
          description:
              'Trendy oversized knit vest. Perfect for layering over shirts.',
          sizes: ['One Size'],
          isFeatured: true,
          category: 'Knitwear',
        ),
        ProductModel(
          id: '',
          name: 'Ribbed Beanie',
          price: 45.00,
          image:
              'https://images.unsplash.com/photo-1576871333019-220f9343858c?w=800&q=80',
          description:
              'Soft ribbed beanie to keep you warm and stylish. One size fits all.',
          sizes: ['One Size'],
          isFeatured: false,
          category: 'Knitwear',
        ),
        ProductModel(
          id: '',
          name: 'Crochet Shawl',
          price: 110.00,
          image:
              'https://images.unsplash.com/photo-1555529731-4c947094d37b?w=800&q=80',
          description:
              'Beautifully handcrafted crochet shawl. Lightweight and delicate.',
          sizes: ['One Size'],
          isFeatured: false,
          category: 'Knitwear',
        ),
      ];

      for (var product in products) {
        await collection.add(product.toMap());
      }
      debugPrint('Database seeded successfully.');
      return true;
    } catch (e) {
      debugPrint('Seeding failed: $e');
      return false;
    }
  }
}
